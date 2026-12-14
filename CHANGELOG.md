# Changelog

All notable changes to the Matchstick Production System. The format follows
[Keep a Changelog](https://keepachangelog.com/), and versions follow
[semantic versioning](docs/versioning.md). Versions before 1.6.0 were assigned
after the fact, from the commit history.

## [Unreleased]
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
