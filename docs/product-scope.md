# Product scope

**Product:** Matchstick Production System (studio operations dashboard)
**Live:** https://taskmanagement.matchstickstudios.in
**Current version:** 1.7.0, design 1.7.0 (see [versioning.md](versioning.md))
**Design file:** [Figma — Matchstick Production System](https://www.figma.com/design/ezbPRCSOwaghjYKTFhGxAm)
**Source brief:** [Product brief & roadmap](../Matchstick-Studios-Product-Brief-and-Roadmap.md)

## 1. Purpose

One workspace for every client, every deliverable and clear ownership. The
dashboard replaces spreadsheets and scattered task lists, and answers the nine
daily production questions:

1. What needs to be produced?
2. For which client?
3. How many creatives, and in what formats?
4. Who owns each task?
5. What is due today or this week?
6. What is waiting for revision or approval?
7. What is scheduled to publish?
8. Which work is delayed or blocked?
9. What has been delivered to the client?

## 2. Users and roles

| Role | Who | Default access |
|---|---|---|
| Admin | Founder / studio lead | Everything, including Clients (billing) and Users & access |
| Editor | Team members (creative, performance, development) | Edit production pages; view reports |
| Viewer | Clients or observers | View only; no billing, no admin |
| Disabled | Removed or cancelled invite | No access |

Access is set per feature at three levels — **None / View / Edit** — first by
role, then optionally overridden per person. The database enforces it (row-level
security and the `guard_workspace` trigger), not just the interface.

## 3. Feature inventory

Status key: ✅ built and live · 🟡 partial · ⬜ not started

### Workspace

| Feature | Status | Notes |
|---|---|---|
| Overview | ✅ | Commitments, approvals, production, late work, today's tasks, upcoming publishing |
| Status board | ✅ | Answers the nine questions; filter by client and owner |
| Content calendar | ✅ | Month grid with design / revision / approval / publish milestones; day list; plan PDF import; item details with brief, per-step assignees, comments and Drive links; My work; email notifications ([calendar.md](calendar.md)) |
| Daily task queue | ✅ | Milestones due on a chosen day; tick to complete |

### Management

| Feature | Status | Notes |
|---|---|---|
| Account setup | ✅ | Accounts, posting targets, format mix, calendar colour per account, Instagram and Drive links |
| Batch scheduler | ✅ | Quantities → dated content items, with a duplicate-cycle warning |
| Custom cycles (e.g. 45-day cycle with blogs) | ✅ | Stored as account settings, not hard-coded |
| Social handles | ✅ | |
| Approved content library | ✅ | |
| Production pipeline | ✅ | Brief → production → internal review → client review → approved |
| UI/UX, Performance and Development trackers | ✅ | Department task boards |
| Team workload | ✅ | Open work per person |
| Weekly planner (Kanban) | 🟡 | Columns by status; no drag-and-drop yet |
| Reports & delivery | ✅ | |
| Links & settings | ✅ | |
| Export data | ✅ | JSON export of the workspace |

### Admin

| Feature | Status | Notes |
|---|---|---|
| Sign-in, profiles, password reset | ✅ | Supabase Auth |
| Email invites with a role | ✅ | Invite → email link → create password → signed in |
| Role and per-person permissions | ✅ | None / View / Edit per feature |
| Clients (contracts and billing) | ✅ | Live/onboarding status, fee, contract, monthly bills, payments, overdue |
| Live sync between users | ✅ | Realtime updates; conflict-safe saves |

### Experience

| Feature | Status | Notes |
|---|---|---|
| Responsive layout (desktop, tablet, phone) | ✅ | Drawer navigation under 900px; bottom-sheet dialogs under 640px |
| Themed dialogs (no browser pop-ups) | ✅ | Assign task, add content, add account, record payment, all confirmations |
| Show/hide password | ✅ | |
| Logo and favicon (matchstick with a pencil) | ✅ | |

## 4. In scope for the next releases (P1)

Taken from the brief's P1 list and ordered by value to the team:

1. Activity history and audit log (who changed what, and when), with restore.
2. Drag-and-drop on the Weekly planner.
3. Comments on Weekly planner tasks (content items have them since 1.7.0).
4. Scheduled deadline and overdue reminder emails (change emails shipped in 1.7.0).
5. Multiple revision rounds and a client approval workflow.
6. Asset previews and Drive browsing (Drive links on content items shipped in 1.7.0).
7. CSV / Excel export.
8. Recurring tasks and task dependencies.
9. Workload and capacity planning.
10. Dark mode (tokens are ready in Figma).

## 5. Out of scope (P2–P3, scheduled separately)

- Integrations: Google Drive browsing, Google Calendar, Meta / Google Ads, GA4, WhatsApp, CRM, direct social publishing.
- Client portal with feedback on creative previews.
- Time tracking, profitability and retainer tracking, capacity forecasting.
- AI-assisted briefs and calendar suggestions.
- Multi-workspace / multi-brand support and custom fields.

## 6. Constraints

- **Hosting:** static single page (`index.html`) on GitHub Pages; the browser may cache a release for up to 10 minutes.
- **Backend:** Supabase (Postgres, Auth, Realtime). Only the publishable key is ever in the page; the service-role key never leaves Supabase.
- **Email:** invites and resets go through Resend SMTP on the studio domain.
- **Data model:** the shared workspace is one JSON document (`public.workspace`); client billing lives in its own admin-only tables.

## 7. Success criteria

- Anyone with Edit access can add a client and generate a month of content without developer help.
- Every content item has a client, format, owner, milestone dates and status.
- Late, blocked and approval-pending work is visible on the Status board within one click.
- Changes made by one person appear for everyone else without a refresh.
- Data survives logout, refresh and a change of device.

## 8. Product principle

One primary owner per task. Clear deliverables. Visible deadlines. Separate
internal and client approvals. Traceable revisions. No hidden or lost tasks.
