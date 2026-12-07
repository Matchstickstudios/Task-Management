-- Matchstick dashboard: user profiles, roles and the shared workspace.
-- Run once in Supabase → SQL Editor → New query → paste → Run.
--
-- Roles
--   pending : signed up, waiting for an admin; cannot see anything
--   viewer  : can read the calendar and dashboard, cannot change anything
--   editor  : can add and update calendar content, tasks and accounts
--   admin   : everything an editor can do, plus manage users and roles
--
-- The first person to sign up becomes admin automatically. Everyone after
-- that starts as "pending" until an admin gives them a role.

-- ── Tables ────────────────────────────────────────────────────────────────
create table if not exists public.profiles (
  id         uuid primary key references auth.users (id) on delete cascade,
  email      text not null,
  full_name  text not null default '',
  role       text not null default 'pending'
             check (role in ('pending', 'viewer', 'editor', 'admin')),
  created_at timestamptz not null default now()
);

create table if not exists public.workspace (
  id         int primary key default 1 check (id = 1),
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id)
);

-- ── Helpers ───────────────────────────────────────────────────────────────
create or replace function public.my_role()
returns text language sql stable security definer set search_path = '' as $$
  select role from public.profiles where id = auth.uid()
$$;

-- New sign-up → profile row. First user ever becomes admin.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, email, full_name, role)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    case when exists (select 1 from public.profiles where role = 'admin')
         then 'pending' else 'admin' end
  );
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Only admins may change roles; never leave the workspace without an admin.
create or replace function public.protect_profile()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if (new.role is distinct from old.role
      or new.email is distinct from old.email
      or new.id <> old.id)
     and coalesce(public.my_role(), '') <> 'admin' then
    raise exception 'Only admins can change roles';
  end if;
  if old.role = 'admin' and new.role <> 'admin'
     and not exists (select 1 from public.profiles
                     where role = 'admin' and id <> old.id) then
    raise exception 'At least one admin is required';
  end if;
  return new;
end $$;

drop trigger if exists protect_profile on public.profiles;
create trigger protect_profile
  before update on public.profiles
  for each row execute function public.protect_profile();

-- ── Row level security (this is what actually enforces the roles) ─────────
alter table public.profiles  enable row level security;
alter table public.workspace enable row level security;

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
drop policy if exists "workspace: admin creates"  on public.workspace;
create policy "workspace: members read" on public.workspace
  for select to authenticated
  using (public.my_role() in ('viewer', 'editor', 'admin'));
create policy "workspace: editors update" on public.workspace
  for update to authenticated
  using (public.my_role() in ('editor', 'admin'))
  with check (public.my_role() in ('editor', 'admin'));
create policy "workspace: admin creates" on public.workspace
  for insert to authenticated
  with check (public.my_role() = 'admin');

-- Live updates: everyone sees each other's calendar changes without refreshing.
do $$ begin
  alter publication supabase_realtime add table public.workspace;
exception when duplicate_object then null; end $$;

-- ── Table privileges ──────────────────────────────────────────────────────
-- Newer Supabase projects do not grant these automatically. Signed-in users
-- get table access here; the row level security policies above still decide
-- what each role may actually read or change. Signed-out visitors get nothing.
grant usage on schema public to authenticated;
grant select, update on public.profiles to authenticated;
grant select, insert, update on public.workspace to authenticated;
