# Changelog

All notable changes to the Matchstick Production System. The format follows
[Keep a Changelog](https://keepachangelog.com/), and versions follow
[semantic versioning](docs/versioning.md). Versions before 1.6.0 were assigned
after the fact, from the commit history.

## [Unreleased]

## [1.8.0] — 2026-12-16
### Added
- Account tabs across the top of the calendar: All accounts plus one tab per account, with open and overdue counts. Picking a tab shows only that account's plans, calendar, day list and items, and preselects it in the batch scheduler.
- Calendar filters: person (everyone, me, unassigned or anyone on the team), format, step and status. They apply to the grid, the day list and the new item list, and are remembered while the tab is open.
- Items and assignments list under the calendar: tick items (or tick all shown), then assign any of the four steps to a person, set the status, move every date by a number of days, or delete. This month, upcoming or all dates.
- Import plan: filter pieces by format, pillar, person or search; tick pieces and assign chosen steps to a person; pick a person for each step on each piece; leave pieces out or bring them back. Re-importing keeps current people unless you change them.
- Add content: Blog format, post time, status and a person for each step.
- Assign task: tick one or more people from a filterable list (by name, role or team). Each person gets their own copy of the task and an email.

## [1.7.0] — 2026-12-14
### Added
- Import a client's content-plan PDF from the calendar. The preview shows every piece, its date, time, format, pillar and brief, and lets you fix titles and dates before importing. Each piece gets Design, Revision, Approval and Post dates and default assignees. Re-importing a revised plan updates it in place.
- Plan markers (Start, Review, holidays, End) on the calendar, and plan cards with progress and Remove.
- Item details panel: status, post time, the four dates with an assignee for each, the full brief, Google Drive links and comments. Opens from the calendar, the day list and the Production pipeline.
- My work: every step assigned to you, grouped by Overdue, Today, Next 7 days, Later and Done, with a count in the sidebar.
- "Assigned to me" filter on the calendar.
- Email notifications through Resend for assignments, reassignments, date changes, the next step becoming due, comments, @mentions, Drive links and removals. Bulk changes are grouped into one email per person.
- Database: `members()`, `item_comments` and `notifications`, with row-level security. Emails are sent by the database through `pg_net`, so no server is needed. See docs/calendar.md for the one-time setup.
### Changed
- Calendar events show the step and the piece's code and title. They are clickable, and done or overdue steps are marked.
- Calendar columns keep equal widths when titles are long.
### Added (design and docs — no app change)
- Figma design 1.7.0: all 30 desktop and 12 mobile screens, with auth modes, loading, empty, error and conflict states, a client editor and an access dialog.
- Prototype links: every sidebar link, sign-in flows, the Assign task dialog and the client editor. Four flow starting points.
- Tokens: a Dark mode for colour, plus Typography, Layout (Desktop / Tablet / Mobile), Motion, Elevation and Component collections, and a Tokens reference page.
- Docs: a user guide by role, a challenges case study, and design management (screen inventory, handoff rules, QA checklist).
### Fixed
- Governance names Hari Krishna as design owner; product scope marks calendar colours as built.

## [1.6.0] — 2026-12-07
### Added
- Themed in-app dialogs: Assign task, Add content item, Add account and Record payment are each a single form with dropdowns and date pickers.
- Matching confirmation cards for cancelling or deleting bills, cancelling invites, duplicate bills and monthly bill generation.
- Bottom-sheet dialogs on phones.
- Design system and product spec in Figma; docs for scope, design system, versioning and governance.
### Removed
- All browser `prompt()` and `confirm()` pop-ups.

## [1.5.0] — 2026-12-07
### Changed
- New logo and favicon: the Matchstick mark with a pencil as the stick.

## [1.4.1] — 2026-12-07
### Fixed
- The desktop sidebar no longer cuts off the last pages, and the footer no longer overlaps the menu.

## [1.4.0] — 2026-12-07
### Added
- Admin-only Clients page: live/onboarding status, contracts, monthly fees, bills, payments and overdue tracking.
### Changed
- The old "Client management" page is renamed "Account setup".

## [1.3.0] — 2026-12-07
### Added
- Status board answering the nine daily production questions, with client and owner filters.

## [1.2.0] — 2026-12-07
### Added
- Mobile and tablet layouts: drawer navigation, compact top bar, colour-bar calendar events, scrollable tables.
- Show/hide buttons on password fields.

## [1.1.0] — 2026-12-07
### Added
- Admin dashboard: email invites with a role, and per-role and per-person feature permissions (None / View / Edit).

## [1.0.0] — 2026-12-07
### Added
- Sign-in, user profiles and role-based access backed by Supabase, with live sync between users.

## [0.2.0] — 2026-12-07
### Added
- Product brief and roadmap.

## [0.1.0] — 2026-12-07
### Added
- Prototype dashboard published at taskmanagement.matchstickstudios.in.
