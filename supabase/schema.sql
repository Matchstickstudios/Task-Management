-- Matchstick dashboard: invite-only accounts, roles, per-feature permissions
-- and the shared workspace.
--
-- Run in Supabase → SQL Editor → New query → paste → Run.
-- Safe to run again on an existing project: it upgrades in place and keeps
-- all accounts and workspace data.
--
-- Roles
--   admin    : everything, including the admin dashboard
--   editor   : whatever the "Editor" column of the permission matrix allows
--   viewer   : whatever the "Viewer" column of the permission matrix allows
--   disabled : no access (used to remove someone)
--
-- Each feature has a level: none (hidden) / view / edit. A person's level is
-- their personal override if one is set, otherwise their role's level.
-- Accounts are invite-only: an admin adds an invite, then the person gets an
-- email link, sets a password and is in with the invited role.

-- ── Tables ────────────────────────────────────────────────────────────────
create table if not exists public.profiles (
  id         uuid primary key references auth.users (id) on delete cascade,
  email      text not null,
  full_name  text not null default '',
  role       text not null default 'disabled',
  created_at timestamptz not null default now()
);
alter table public.profiles add column if not exists overrides    jsonb   not null default '{}'::jsonb;
alter table public.profiles add column if not exists password_set boolean not null default true;
alter table public.profiles add column if not exists invited_by   uuid references auth.users (id);
alter table public.profiles alter column role set default 'disabled';

create table if not exists public.workspace (
  id         int primary key default 1 check (id = 1),
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id)
);

create table if not exists public.invites (
  email      text primary key check (email = lower(email)),
  full_name  text not null default '',
  role       text not null check (role in ('admin', 'editor', 'viewer')),
  overrides  jsonb not null default '{}'::jsonb,
  invited_by uuid references auth.users (id),
  created_at timestamptz not null default now()
);

create table if not exists public.role_permissions (
  role  text primary key check (role in ('editor', 'viewer')),
  perms jsonb not null default '{}'::jsonb
);
insert into public.role_permissions (role, perms) values
  ('editor', '{"calendar":"edit","tasks":"edit","clients":"edit","handles":"view","approved":"view","workflow":"edit","uiux":"edit","performance":"edit","development":"edit","team":"view","weekly":"edit","reports":"view","settings":"edit"}'),
  ('viewer', '{"calendar":"view","tasks":"view","clients":"view","handles":"view","approved":"view","workflow":"view","uiux":"view","performance":"view","development":"view","team":"view","weekly":"view","reports":"view","settings":"view"}')
on conflict (role) do nothing;

-- ── Helpers ───────────────────────────────────────────────────────────────
create or replace function public.my_role()
returns text language sql stable security definer set search_path = '' as $$
  select role from public.profiles where id = auth.uid()
$$;

-- True when the signed-in person has "edit" on at least one of the features.
create or replace function public.can_edit_any(features text[])
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1
    from public.profiles p
    left join public.role_permissions rp on rp.role = p.role
    cross join unnest(features) as f
    where p.id = auth.uid()
      and p.role in ('editor', 'viewer')
      and coalesce(p.overrides ->> f, rp.perms ->> f, 'none') = 'edit'
  )
$$;

-- ── Triggers ──────────────────────────────────────────────────────────────
-- Disable the triggers while migrating old rows.
drop trigger if exists protect_profile on public.profiles;
alter table public.profiles drop constraint if exists profiles_role_check;
update public.profiles set role = 'disabled' where role = 'pending';
alter table public.profiles add constraint profiles_role_check
  check (role in ('admin', 'editor', 'viewer', 'disabled'));

-- New account → profile. The very first account becomes admin; after that an
-- invite is required, and the invite decides the role.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
declare inv public.invites%rowtype;
begin
  if not exists (select 1 from public.profiles where role = 'admin') then
    insert into public.profiles (id, email, full_name, role, password_set)
    values (new.id, lower(new.email),
            coalesce(new.raw_user_meta_data ->> 'full_name', ''), 'admin', true);
    return new;
  end if;

  select * into inv from public.invites where email = lower(new.email);
  if not found then
    raise exception 'This workspace is invite-only. Ask an admin to invite %.', new.email;
  end if;

  insert into public.profiles (id, email, full_name, role, overrides, password_set, invited_by)
  values (new.id, lower(new.email), inv.full_name, inv.role, inv.overrides, false, inv.invited_by);
  delete from public.invites where email = inv.email;
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- People may edit their own name and password flag; only admins may change
-- roles or permissions. Never leave the workspace without an admin.
create or replace function public.protect_profile()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if auth.uid() is not null and coalesce(public.my_role(), '') <> 'admin'
     and (new.role is distinct from old.role
          or new.overrides is distinct from old.overrides
          or new.email is distinct from old.email
          or new.invited_by is distinct from old.invited_by
          or new.id <> old.id) then
    raise exception 'Only admins can change roles and permissions';
  end if;
  if old.role = 'admin' and new.role <> 'admin'
     and not exists (select 1 from public.profiles
                     where role = 'admin' and id <> old.id) then
    raise exception 'At least one admin is required';
  end if;
  return new;
end $$;

create trigger protect_profile
  before update on public.profiles
  for each row execute function public.protect_profile();

-- Per-feature edit control on the workspace. Each part of the data belongs to
-- the pages that edit it; a change to that part needs "edit" on one of them.
create or replace function public.guard_workspace()
returns trigger language plpgsql security definer set search_path = '' as $$
declare k text;
begin
  if auth.uid() is null or public.my_role() = 'admin' then
    return new;
  end if;
  for k in
    select jsonb_object_keys(coalesce(old.data, '{}'::jsonb) || coalesce(new.data, '{}'::jsonb))
  loop
    if (new.data -> k) is distinct from (old.data -> k)
       and not public.can_edit_any(case k
             when 'items'     then array['calendar', 'workflow']
             when 'checks'    then array['tasks']
             when 'clients'   then array['clients']
             when 'workTasks' then array['uiux', 'performance', 'development', 'weekly']
             when 'settings'  then array['settings']
             else array[]::text[] end) then
      raise exception 'You do not have permission to change this part of the workspace (%)', k;
    end if;
  end loop;
  return new;
end $$;

drop trigger if exists guard_workspace on public.workspace;
create trigger guard_workspace
  before update on public.workspace
  for each row execute function public.guard_workspace();

-- ── Row level security ────────────────────────────────────────────────────
alter table public.profiles         enable row level security;
alter table public.workspace        enable row level security;
alter table public.invites          enable row level security;
alter table public.role_permissions enable row level security;

drop policy if exists "profiles: read own or admin"   on public.profiles;
drop policy if exists "profiles: update own or admin" on public.profiles;
create policy "profiles: read own or admin" on public.profiles
  for select to authenticated
  using (id = auth.uid() or public.my_role() = 'admin');
create policy "profiles: update own or admin" on public.profiles
  for update to authenticated
  using (id = auth.uid() or public.my_role() = 'admin')
  with check (id = auth.uid() or public.my_role() = 'admin');

drop policy if exists "workspace: members read"   on public.workspace;
drop policy if exists "workspace: editors update" on public.workspace;
drop policy if exists "workspace: members update" on public.workspace;
drop policy if exists "workspace: admin creates"  on public.workspace;
create policy "workspace: members read" on public.workspace
  for select to authenticated
  using (public.my_role() in ('viewer', 'editor', 'admin'));
create policy "workspace: members update" on public.workspace
  for update to authenticated
  using (public.my_role() in ('viewer', 'editor', 'admin'))
  with check (public.my_role() in ('viewer', 'editor', 'admin'));
create policy "workspace: admin creates" on public.workspace
  for insert to authenticated
  with check (public.my_role() = 'admin');

drop policy if exists "invites: admin only" on public.invites;
create policy "invites: admin only" on public.invites
  for all to authenticated
  using (public.my_role() = 'admin')
  with check (public.my_role() = 'admin');

drop policy if exists "role_permissions: members read" on public.role_permissions;
drop policy if exists "role_permissions: admin write"  on public.role_permissions;
create policy "role_permissions: members read" on public.role_permissions
  for select to authenticated
  using (public.my_role() in ('viewer', 'editor', 'admin'));
create policy "role_permissions: admin write" on public.role_permissions
  for update to authenticated
  using (public.my_role() = 'admin')
  with check (public.my_role() = 'admin');

-- ── Table privileges ──────────────────────────────────────────────────────
-- Newer Supabase projects do not grant these automatically. Signed-in users
-- get table access here; the policies and triggers above still decide what
-- each person may actually read or change. Signed-out visitors get nothing.
grant usage on schema public to authenticated;
grant select, update on public.profiles to authenticated;
grant select, insert, update on public.workspace to authenticated;
grant select, insert, update, delete on public.invites to authenticated;
grant select, update on public.role_permissions to authenticated;

-- Live updates: everyone sees each other's changes without refreshing.
do $$ begin
  alter publication supabase_realtime add table public.workspace;
exception when duplicate_object then null; end $$;

-- ── Clients: onboarding, contracts and billing (admins only) ─────────────
-- Kept out of the shared workspace on purpose: editors and viewers can read
-- the workspace, but only admins can read or change anything below.
create table if not exists public.client_accounts (
  client_id          text primary key,          -- same id as the workspace client
  status             text not null default 'onboarding'
                     check (status in ('lead', 'onboarding', 'live', 'paused', 'ended')),
  onboarded_on       date,
  contact_name       text not null default '',
  contact_email      text not null default '',
  contact_phone      text not null default '',
  monthly_fee        numeric(12, 2) not null default 0 check (monthly_fee >= 0),
  billing_day        int not null default 5 check (billing_day between 1 and 28),
  contract_signed    boolean not null default false,
  contract_signed_on date,
  contract_end       date,
  contract_url       text not null default '',
  notes              text not null default '',
  updated_at         timestamptz not null default now()
);

create table if not exists public.client_invoices (
  id          uuid primary key default gen_random_uuid(),
  client_id   text not null references public.client_accounts (client_id) on delete cascade,
  period      date not null,                    -- first day of the billed month
  amount      numeric(12, 2) not null check (amount >= 0),
  due_date    date,
  status      text not null default 'pending'
              check (status in ('pending', 'partial', 'paid', 'cancelled')),
  paid_amount numeric(12, 2) not null default 0 check (paid_amount >= 0),
  paid_on     date,
  method      text not null default '',
  reference   text not null default '',
  notes       text not null default '',
  created_at  timestamptz not null default now()
);
create index if not exists client_invoices_client_period on public.client_invoices (client_id, period);

alter table public.client_accounts enable row level security;
alter table public.client_invoices enable row level security;

drop policy if exists "client_accounts: admin only" on public.client_accounts;
create policy "client_accounts: admin only" on public.client_accounts
  for all to authenticated
  using (public.my_role() = 'admin')
  with check (public.my_role() = 'admin');

drop policy if exists "client_invoices: admin only" on public.client_invoices;
create policy "client_invoices: admin only" on public.client_invoices
  for all to authenticated
  using (public.my_role() = 'admin')
  with check (public.my_role() = 'admin');

grant select, insert, update, delete on public.client_accounts to authenticated;
grant select, insert, update, delete on public.client_invoices to authenticated;

-- ── Calendar: people, comments and email notifications ─────────────────────
-- Content items and imported plans stay in the shared workspace (data.items
-- and data.plans; only admins can change data.plans). Comments, Drive links
-- and notifications live in their own tables so that anyone with access can
-- comment or attach a file, even with view-only access to the calendar.

-- Everyone who can be assigned work. Members can't read each other's
-- profiles directly, so this returns only what assignment needs.
create or replace function public.members()
returns table (id uuid, full_name text, email text, role text)
language sql stable security definer set search_path = '' as $$
  select p.id, p.full_name, p.email, p.role
  from public.profiles p
  where p.role in ('admin', 'editor', 'viewer')
    and public.my_role() in ('admin', 'editor', 'viewer')
  order by lower(coalesce(nullif(p.full_name, ''), p.email))
$$;
revoke execute on function public.members() from public, anon;
grant execute on function public.members() to authenticated;

create table if not exists public.item_comments (
  id         uuid primary key default gen_random_uuid(),
  item_id    text not null,                    -- id of the content item in the workspace
  author_id  uuid not null default auth.uid() references auth.users (id) on delete cascade,
  body       text not null default '' check (char_length(body) <= 4000),
  links      jsonb not null default '[]'::jsonb check (jsonb_typeof(links) = 'array'),
  created_at timestamptz not null default now()
);
create index if not exists item_comments_item on public.item_comments (item_id, created_at);

create table if not exists public.notifications (
  id            uuid primary key default gen_random_uuid(),
  recipient_id  uuid not null references auth.users (id) on delete cascade,
  actor_id      uuid not null default auth.uid() references auth.users (id) on delete cascade,
  kind          text not null default 'update',
  item_id       text,
  subject       text not null check (char_length(subject) <= 200),
  body          text not null default '' check (char_length(body) <= 6000),
  link          text not null default '',
  email_status  text not null default 'queued',
  email_request bigint,
  created_at    timestamptz not null default now()
);
create index if not exists notifications_recipient on public.notifications (recipient_id, created_at desc);

alter table public.item_comments enable row level security;
alter table public.notifications enable row level security;

drop policy if exists "item_comments: members read"     on public.item_comments;
drop policy if exists "item_comments: members write own" on public.item_comments;
drop policy if exists "item_comments: own or admin delete" on public.item_comments;
create policy "item_comments: members read" on public.item_comments
  for select to authenticated
  using (public.my_role() in ('viewer', 'editor', 'admin'));
create policy "item_comments: members write own" on public.item_comments
  for insert to authenticated
  with check (author_id = auth.uid() and public.my_role() in ('viewer', 'editor', 'admin'));
create policy "item_comments: own or admin delete" on public.item_comments
  for delete to authenticated
  using (author_id = auth.uid() or public.my_role() = 'admin');

drop policy if exists "notifications: read own"     on public.notifications;
drop policy if exists "notifications: members send" on public.notifications;
create policy "notifications: read own" on public.notifications
  for select to authenticated
  using (recipient_id = auth.uid() or actor_id = auth.uid() or public.my_role() = 'admin');
create policy "notifications: members send" on public.notifications
  for insert to authenticated
  with check (
    actor_id = auth.uid()
    and recipient_id <> auth.uid()
    and public.my_role() in ('viewer', 'editor', 'admin')
    and exists (select 1 from public.profiles p
                where p.id = recipient_id and p.role in ('admin', 'editor', 'viewer'))
  );

grant select, insert, delete on public.item_comments to authenticated;
grant select, insert on public.notifications to authenticated;

do $$ begin
  alter publication supabase_realtime add table public.item_comments;
exception when duplicate_object then null; end $$;

-- Email: each new notification is sent through Resend's API by the database
-- itself (pg_net), so no server or Edge Function is needed. One-time setup,
-- in a separate query (keep the key out of this file):
--   select vault.create_secret('re_your_resend_api_key', 'resend_api_key');
--   select vault.create_secret('Matchstick Tasks <tasks@your-verified-domain>', 'notify_from');
-- Until both exist, notifications are stored with email_status 'not configured'.
create extension if not exists pg_net;

create or replace function public.html_text(t text)
returns text language sql immutable set search_path = '' as $$
  select replace(replace(replace(replace(coalesce(t, ''), '&', '&amp;'), '<', '&lt;'), '>', '&gt;'), E'\n', '<br>')
$$;

create or replace function public.email_notification()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  api_key text; sender text; to_email text; to_name text; actor text; html text;
begin
  select decrypted_secret into api_key from vault.decrypted_secrets where name = 'resend_api_key' limit 1;
  select decrypted_secret into sender  from vault.decrypted_secrets where name = 'notify_from' limit 1;
  select email, full_name into to_email, to_name from public.profiles where id = new.recipient_id;
  select coalesce(nullif(full_name, ''), email) into actor from public.profiles where id = new.actor_id;
  if api_key is null or sender is null then new.email_status := 'not configured'; return new; end if;
  if to_email is null or to_email = '' then new.email_status := 'no email'; return new; end if;
  if new.link !~ '^https://' then new.link := ''; end if;
  html := '<div style="font-family:Inter,Arial,sans-serif;color:#1f1b16;max-width:560px">'
       || '<p style="margin:0 0 4px;color:#8a8076;font-size:12px;letter-spacing:.08em;text-transform:uppercase">Matchstick tasks</p>'
       || '<h2 style="margin:0 0 14px;font-size:20px">' || public.html_text(new.subject) || '</h2>'
       || '<p style="margin:0 0 6px">Hi ' || public.html_text(coalesce(nullif(split_part(to_name, ' ', 1), ''), 'there')) || ',</p>'
       || '<p style="margin:0 0 18px;line-height:1.55">' || public.html_text(new.body) || '</p>'
       || case when new.link <> '' then '<p><a href="' || public.html_text(new.link)
            || '" style="background:#e56b4a;color:#fff;padding:10px 16px;border-radius:8px;text-decoration:none;font-weight:600">Open in Matchstick</a></p>' else '' end
       || '<p style="margin:22px 0 0;color:#8a8076;font-size:12px">Sent because ' || public.html_text(coalesce(actor, 'a teammate'))
       || ' assigned or updated work for you.</p></div>';
  new.email_request := net.http_post(
    url     := 'https://api.resend.com/emails',
    headers := jsonb_build_object('Authorization', 'Bearer ' || api_key, 'Content-Type', 'application/json'),
    body    := jsonb_build_object('from', sender, 'to', jsonb_build_array(to_email),
                                  'subject', new.subject, 'html', html,
                                  'text', new.body || case when new.link <> '' then E'\n\n' || new.link else '' end)
  );
  new.email_status := 'sent';
  return new;
end $$;

drop trigger if exists email_notification on public.notifications;
create trigger email_notification
  before insert on public.notifications
  for each row execute function public.email_notification();

-- Make the API see the new tables and functions straight away.
notify pgrst, 'reload schema';
