# Versioning

The app, the Figma file and these docs share **one version number**.

## Scheme: semantic versioning (MAJOR.MINOR.PATCH)

| Bump | When | Examples |
|---|---|---|
| **MAJOR** (2.0.0) | Something existing users rely on changes or breaks: a data-model migration, a role or permission model change, removing a page | Moving the workspace JSON into separate tables; adding a client portal login |
| **MINOR** (1.7.0) | A new feature or page, or a visible design change, that keeps existing data working | Activity history, drag-and-drop planner, a new component |
| **PATCH** (1.6.1) | Fixes and polish with no new capability | Layout fix, copy change, a validation bug |

A database schema change is at least MINOR. If existing rows must be migrated,
or an old page can no longer read the data, it is MAJOR.

## Where the version lives

| Place | How |
|---|---|
| Git | An annotated tag `vX.Y.Z` on the release commit |
| App | Sidebar footer, "Matchstick Studios · vX.Y" |
| Figma | A named version in File → Version history: `vX.Y.Z — summary`; the Cover page shows the current version |
| Docs | [CHANGELOG.md](../CHANGELOG.md), plus the version line at the top of each doc |

## Release process

1. **Branch.** Work on a branch named `feature/…` or `fix/…`. Small fixes may go straight to `main` if a second person isn't available to review.
2. **Design first for MINOR and MAJOR.** Update the Figma screens and components, and get the design owner's sign-off.
3. **Schema first.** If `supabase/schema.sql` changed, run it in the Supabase SQL editor **before** pushing the page that needs it.
4. **Test.** Check locally on desktop and phone widths as admin, editor and viewer.
5. **Changelog.** Add an entry under the new version in `CHANGELOG.md`.
6. **Merge and tag.** Merge to `main`, then tag: `git tag -a v1.7.0 -m "v1.7.0 — summary"` and `git push --tags`.
7. **Verify live.** GitHub Pages rebuilds in about a minute. Hard-reload (Cmd+Shift+R) and check the feature.
8. **Figma.** Save a named version `v1.7.0 — summary`.

## Rollback

- **Page:** `git revert <commit>` and push. Pages redeploys the previous behaviour.
- **Schema:** every schema change must ship with a reverse script in the pull request. Back up the `workspace` row (Export data) before running a schema change.

## Release history

Versions before 1.6.0 were assigned after the fact, from the commit history.

| Version | Date | Commit | Summary |
|---|---|---|---|
| 0.1.0 | 2026-12-07 | d424686 | Prototype dashboard uploaded; custom domain connected |
| 0.2.0 | 2026-12-07 | a7ac3f1 | Product brief and roadmap added |
| 1.0.0 | 2026-12-07 | f8b6ebe | Sign-in, user profiles and role-based access (Supabase) |
| 1.1.0 | 2026-12-07 | e35dfba | Admin dashboard: email invites, per-feature and per-person permissions |
| 1.2.0 | 2026-12-07 | 51fcbd2 | Mobile-friendly layout; show-password buttons |
| 1.3.0 | 2026-12-07 | 3a805da | Status board for the daily production questions |
| 1.4.0 | 2026-12-07 | 3a6c4f2 | Admin-only Clients page: contracts and billing history |
| 1.4.1 | 2026-12-07 | 2b2f5af | Desktop sidebar no longer cuts off the last pages |
| 1.5.0 | 2026-12-07 | 58e5de6 | New logo: a matchstick with a pencil for the stick |
| 1.6.0 | 2026-12-07 | 6ec1c1a | Themed in-app dialogs replace browser pop-ups; design system and docs |
| 1.7.0 | 2026-12-14 | b73356a | Plan PDF import, item details, per-step assignees, comments, Drive links, My work, email notifications |
| 1.8.0 | 2026-12-16 | — | Calendar filters, bulk assign list, import filters and per-piece people, multi-person Assign task |

The full notes are in [CHANGELOG.md](../CHANGELOG.md).
