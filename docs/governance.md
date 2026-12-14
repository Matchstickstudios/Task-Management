# Governance

How decisions get made, who owns what, and how changes reach the live
dashboard safely.

## 1. Owners

| Area | Owner (accountable) | Backup |
|---|---|---|
| Product scope and priorities | Rohit — Founder | — |
| Design system and Figma file | Design owner (UI/UX) | Ramnath |
| Code (`index.html`), hosting, domain | Ramnath — Web & development | Design owner |
| Database, auth, email (Supabase, Resend) | Ramnath | Rohit |
| User access (invites, roles, permissions) | Admins in the app | Rohit |
| Client billing data | Rohit | — |

Fill in the design owner's name when it's decided. One person is accountable for
each area. Others can propose changes, but the owner approves them.

## 2. Sources of truth

| Question | Source |
|---|---|
| What we're building and why | [product-scope.md](product-scope.md) |
| How it should look and behave | Figma file (Foundations, Components, Screens) |
| How it actually behaves | `index.html` on `main`, live at taskmanagement.matchstickstudios.in |
| What the data looks like and who may touch it | `supabase/schema.sql` |
| What changed and when | [CHANGELOG.md](../CHANGELOG.md) and git tags |

If code and Figma disagree, raise it with both owners. Either fix the code, or
update Figma and record that the code was right. Don't leave the two out of sync.

## 3. Change process

| Change type | Needs | Approver |
|---|---|---|
| Copy or bug fix (PATCH) | Local test | Code owner |
| New feature or screen (MINOR) | Figma design, scope entry, test as all three roles | Product owner and design owner |
| New or changed token or component | Figma component and description, docs update | Design owner |
| Schema or permission change | SQL in a pull request with a reverse script; workspace exported first | Code owner and product owner |
| Breaking change (MAJOR) | Written plan, migration and rollback steps, team told in advance | Product owner |

Every change follows the release process in [versioning.md](versioning.md).

## 4. Design system rules

1. **Tokens only.** Use semantic Color, Spacing & Radius variables and the text styles. No raw hex in new designs.
2. **Components before one-offs.** If a pattern appears twice, make it a component, document it, and add its CSS class.
3. **Every component has a description** saying when to use it, its variants, and its CSS class.
4. **Naming:** variables `group/role` (for example `text/secondary`), components in Title Case, variants `Property=Value`.
5. **Accessibility:** body text at least 4.5:1 contrast; ember buttons use 12px+ semibold text; touch targets at least 36px on phones; inputs 16px on phones.
6. **Deprecation:** mark the component `Deprecated — use X` in its name and description for one MINOR release, then remove it.
7. **Library changes** are reviewed on the Components page before any screen uses them.

### Known debt

- Several semantic colours (`bg/subtle`, `bg/hover`, `bg/inverse`, `text/nav`, `text/tertiary`) are hard-coded hex in `index.html`. Promote them to CSS variables in a PATCH.
- `index.html` is one large file. Splitting the CSS and JS into separate files is a candidate for 2.0.

## 5. Access and security

- **Invite-only.** Admins invite people from the Admin dashboard. There is no public sign-up.
- **Least access.** New people start as Viewer or Editor. Admin is only for people who manage billing or users.
- **Offboarding.** Set the person to Disabled on the same day they leave. Review the user list monthly.
- **Keys.** Only the Supabase publishable key appears in the page. The service-role key, database password and Resend API key stay in their dashboards. They are never committed, pasted into chat or shared in docs.
- **Database enforcement.** Permissions are enforced by row-level security and triggers in Postgres. The interface only hides what the database already refuses.
- **Accounts.** Matchstick owns the GitHub repository, Supabase project, Resend account, domain DNS (Hostinger) and Figma file. At least two people have admin access to each.

## 6. Data

- **Backups.** An admin exports the workspace (Overview → Export data) weekly and before every schema change. Keep exports in the studio's Google Drive.
- **Client billing** lives in its own admin-only tables. Never export it to shared folders.
- **Retention.** Cancelled bills stay in history (status `cancelled`). Hard delete is for mistakes only.

## 7. Decision log

| Date | Decision | Why |
|---|---|---|
| 2026-12-07 | Supabase for auth, data and realtime | Free tier, Postgres row-level security, no server to run |
| 2026-12-07 | Invite-only accounts with None/View/Edit per feature | Clients and freelancers need limited, revocable access |
| 2026-12-07 | Resend SMTP on the studio domain | Supabase's default mailer only sends to team addresses |
| 2026-12-07 | Billing in separate admin-only tables | Keeps money data out of the shared workspace JSON |
| 2026-12-07 | Themed dialogs instead of browser pop-ups | Consistent look on every device; one form instead of a chain of prompts |
| 2026-12-07 | One version number across app, Figma and docs | One answer to "which version is this?" |

Add a row for every decision that changes scope, data, access or the design
system.

## 8. Reviews

- **Weekly:** look at the Status board together. Triage new requests into the P1 list or out of scope.
- **Monthly:** review users and roles, check backups exist, and review design-system debt.
- **Per release:** update the changelog, git tag, Figma version and the Cover page version.
