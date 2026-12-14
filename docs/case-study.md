# Case study: challenges and how we overcame them

How the Matchstick Production System went from a single offline HTML page to a
live, invite-only, multi-user dashboard with role-based access. It covers what
went wrong along the way and how each problem was fixed. Versions refer to
[CHANGELOG.md](../CHANGELOG.md).

## The brief in one paragraph

A five-person studio handled every client, every deliverable and who owned each
task through spreadsheets and chat threads. The goal was to replace that with
one workspace that answers nine daily questions, such as *what's due*, *what's
waiting for approval* and *what's late*. The workspace had to stay cheap to run
(a static site plus a managed database) and keep client billing visible only to
the founder.

## At a glance

| # | Challenge | Area | Fix | Since |
|---|---|---|---|---|
| 1 | Signed-in users got "permission denied" on every table | Database | Granted table privileges to the `authenticated` role on top of row-level security | 1.0.0 |
| 2 | Invite emails only reached the project owner | Email | Custom SMTP through Resend on the studio's own domain | 1.1.0 |
| 3 | Invite links opened `localhost:3000` or dropped people at the sign-in screen | Auth | Corrected Site URL and redirect allow-list; verified with a live probe | 1.1.0 |
| 4 | Roles could be bypassed from the browser console | Security | Row-level security plus a `guard_workspace` trigger that checks edit rights per data area | 1.1.0 |
| 5 | Two people editing at once could overwrite each other | Data | Optimistic concurrency on `updated_at` and realtime refresh | 1.0.0 |
| 6 | Releases didn't appear for users | Hosting | Cache-busting while testing, a hard refresh after release, the version shown in the sidebar | 0.1.0 |
| 7 | New bills were overdue the moment they were created | Billing | A 7-day grace period when the billing day has already passed | 1.4.0 |
| 8 | The desktop sidebar cut off the last pages; calendar labels overlapped | Layout | Calendar events became clipped colour bars (1.2.0); sidebar became a scrolling flex column (1.4.1) | 1.2.0 / 1.4.1 |
| 9 | Assigning a task meant clicking through 5+ browser pop-ups | UX | One themed form dialog, plus themed confirm cards and bottom sheets on phones | 1.6.0 |
| 10 | The dashboard was hard to use on a phone | Mobile | Drawer navigation, 16px inputs, stacked layouts, bottom-sheet dialogs | 1.2.0 / 1.6.0 |
| 11 | Design and code drifted apart | Process | One version number across code, Figma and docs; token names that map to CSS variables; governance with named owners | 1.6.0 |

---

## 1. "Permission denied" even when signed in

**What happened.** After moving the workspace to Supabase, every signed-in read
and write failed with `permission denied for table …`. The row-level security
policies were correct.

**Why.** Newer Supabase projects don't automatically give the `authenticated`
role privileges on tables you create. Row-level security decides *which rows* a
user can touch, but only after the role can touch the table at all.

**Fix.** We added explicit `grant select, insert, update … to authenticated` for
each table in `supabase/schema.sql`. Policies still enforce the real rules. The
admin-only billing tables are granted the same way, and their policies admit
only admins.

**Lesson.** Check two layers separately: privileges (can this role use the
table?) and policies (which rows can it use?).

## 2. Invite emails never arrived

**What happened.** Invites to team members' addresses were silently dropped.
Only the project owner's own address received mail.

**Why.** Supabase's built-in email service is for testing. It only sends to the
project team's addresses, and it has a low rate limit.

**Fix.** We set up [Resend](https://resend.com) as custom SMTP and verified the
studio's domain with DNS records at the registrar (Hostinger). Invite and reset
emails now come from the studio's own address.

## 3. Invite links opened the wrong place

**What happened.** Clicking **Confirm** in an invite email opened
`localhost:3000`. After a first fix, it opened the live site but showed the
normal sign-in form, so the new person had no password to type.

**Why.** Supabase builds email links from the project's **Site URL**, which was
still the default `localhost`. The redirect allow-list didn't include the live
domain either. A setting saved in one browser hadn't actually been stored.

**Fix.**
1. We set the Site URL to `https://taskmanagement.matchstickstudios.in` and added it to the redirect allow-list.
2. We confirmed the saved value by calling the auth `verify` endpoint and checking where it redirects, instead of trusting the settings screen.
3. The app now reads the token in the link. It routes first-time users to **Create your password** and recovery links to **Choose a new password**.

**Lesson.** Check outcomes with a real request, not by looking at a settings page.

## 4. Roles that can't be bypassed

**What happened.** The first version of roles only hid buttons. Anyone who
opened the browser console could still save changes.

**Fix.** Enforcement moved into the database:

- **Row-level security** on every table. `profiles` can only be changed by admins, except your own name. Billing tables are admin-only.
- **`protect_profile` trigger.** People can't promote themselves or change their own role.
- **`guard_workspace` trigger.** The shared workspace is one JSON document. On every save, the trigger compares the old and new documents key by key (`items`, `checks`, `clients`, `workTasks`, `settings`). It rejects the save if the person lacks Edit on a feature that writes to a changed key. Those rights come from their role defaults (`role_permissions`) plus their personal overrides.
- **`handle_new_user` trigger.** The very first account becomes the admin. After that, a sign-up only succeeds if a matching invite exists, and it takes the invite's role. Without an invite it is rejected ("This workspace is invite-only").

The interface uses the same `levelFor()` rules. It locks fields and hides pages
so people never meet a server error in normal use.

## 5. Concurrent edits

**What happened.** The workspace is one shared document. If two people saved at
once, the later save would silently replace the earlier one.

**Fix.** Every save sends the `updated_at` value it started from, and the update
only applies if that value still matches. If it doesn't, the app loads the
newer version and tells the person to redo their change. A realtime
subscription pushes everyone else's changes within about a second. The top-bar
pill shows *Live · synced*.

**Trade-off.** One document keeps the app simple and cheap. If the team grows,
the next step is splitting `items` and `workTasks` into their own tables so
saves don't collide.

## 6. Releases that didn't show up

**What happened.** After pushing a fix, people still saw the old version.

**Why.** GitHub Pages lets browsers and its CDN cache pages for about 10 minutes.

**Fix.** While testing we add a `?v=` cache-buster, and after a release users do
a hard refresh. The version number in the sidebar footer
(`Matchstick Studios · v1.6`) shows at a glance which build someone is running.
The release steps in [versioning.md](versioning.md) include checking the deploy
before announcing it.

## 7. Bills born overdue

**What happened.** If a client's billing day was the 5th and the admin added the
month's bill on the 12th, the bill showed as overdue straight away.

**Fix.** `billDueFor()` checks whether the billing day has already passed. If it
has, the bill is due 7 days from today. Overdue now always means the client had
time to pay.

## 8. Layout bugs: sidebar and calendar

- **Sidebar.** At smaller desktop heights the last navigation items fell off the bottom of the fixed sidebar. It's now a flex column whose list scrolls, with the footer pinned.
- **Calendar.** Long event labels overlapped neighbouring days. Each event is now a one-line bar in the account's calendar colour, cut off with an ellipsis. The full list appears under the calendar when you pick a day.

## 9. From browser pop-ups to themed dialogs

**What happened.** Assigning a task meant a chain of `prompt()` boxes: title,
client, owner, priority, date, then a `confirm()`. Pop-ups can't show dropdowns
or date pickers, look different in every browser and break on phones.

**Fix (1.6.0).** One reusable `dialog()` returns a promise with every field's
value, or `null` if cancelled. A matching `confirmBox()` handles confirmations,
with a red style for destructive actions. On screens under 640px both become
bottom sheets. Each form now fits on one screen with proper dropdowns and date
pickers, and nothing appears in browser chrome.

**Gotcha.** The fade-in used `requestAnimationFrame`, which doesn't run in a
hidden tab, so dialogs opened in a background tab stayed invisible. A
`setTimeout` fallback fixed it.

## 10. Mobile

The team reviews work on their phones, so mobile had to be first-class:

- Under 900px the sidebar becomes a drawer (☰) with a shaded backdrop.
- Under 640px: a 56px top bar, single-column layouts and 16px inputs (so iOS doesn't zoom in). Tables scroll sideways and dialogs open as bottom sheets.
- Password fields have a **Show** toggle, because typing hidden passwords on a phone keyboard is error-prone.

## 11. Keeping design, code and docs in sync

**What happened.** The app grew faster than any design file. New screens were
built straight in code.

**Fix.**
- A Figma file that mirrors the app screen for screen (30 desktop, 12 mobile). It uses variables whose code syntax is the CSS variable name, so a designer and a developer point at the same token.
- One version number. It's the git tag, the sidebar footer, the Figma named version and the changelog entry.
- [Governance](governance.md) names an owner for each area. Hari Krishna owns design, Ramnath code and infrastructure, Rohit product and billing. It also sets an approval path for each kind of change.
- A design-management page in Figma tracks the status of every screen (Shipped, Ready for dev, In design) and the QA checklist. See [design-management.md](design-management.md).

---

## What we'd do differently

1. **Write the database rules first.** Doing security after the UI meant re-testing every page.
2. **Set the auth URLs and SMTP on day one.** Invites are the first thing every new user touches.
3. **Use a staging copy.** A second Supabase project and a preview URL would let us test releases without touching live data.

## Results

- The spreadsheet and chat-thread tracking is replaced by one live workspace.
- Five team members, each with a clear owner role. Clients can be given safe, read-only access.
- Billing is visible only to admins, and the database enforces it.
- It works on desktop, tablet and phone.
- Hosting is a static site plus a free-tier database: no servers to maintain.
