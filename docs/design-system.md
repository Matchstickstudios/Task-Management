# Design system

**Figma:** [Matchstick Production System — Design System & Product Spec](https://www.figma.com/design/ezbPRCSOwaghjYKTFhGxAm)
**Version:** 1.6.0 — matches the live app at the same version.

The Figma file is the design source of truth. `index.html` is the code source of
truth. When they disagree, the change process in [governance.md](governance.md)
decides which one moves.

## File structure (Figma pages)

| Page | What it holds |
|---|---|
| Cover | Name, version, status, owners |
| Getting started | How to use the file, page map, naming rules |
| Foundations | Colour, typography, spacing, radius, elevation, breakpoints |
| Tokens | Every variable in all eight collections, with values per mode and the CSS name |
| Components | The component library, each with a description and its CSS class |
| Screens — Desktop | 30 frames (00–29): every page of the app, the client editor, access dialog, auth modes, loading, empty, error states and a Dark mode Overview. Prototype-linked |
| Screens — Mobile | 12 frames (M1–M12): Overview, calendar, drawer, Assign task sheet, sign in, task queue, pipeline, clients, users, profile, states, No access |
| Flows | Invite and onboarding, content milestones, task lifecycle |
| Product scope | Feature inventory and roadmap (mirrors [product-scope.md](product-scope.md)) |
| Versioning | Release history and the version rules (mirrors [versioning.md](versioning.md)) |
| Governance | Ownership and change process (mirrors [governance.md](governance.md)) |
| Design management | Screen inventory and status, handoff rules, QA checklist (mirrors [design-management.md](design-management.md)) |
| User guide by role | Admin, Editor, Viewer and No access (mirrors [user-guide-roles.md](user-guide-roles.md)) |
| Case study | Challenges and how they were solved (mirrors [case-study.md](case-study.md)) |

## Tokens

The file has **eight variable collections**: Primitives, Color (Light · Dark), Spacing & Radius, Typography, Layout (Desktop · Tablet · Mobile), Motion, Elevation and Component. The full list is on the Figma *Tokens* page. The tables below cover the ones used most.

Three variable collections:

- **Primitives** — the raw palette (`neutral/*`, `ember/*`, `green/*`, `amber/*`, `blue/*`). These are hidden from pickers. Never use them directly.
- **Color** — semantic tokens that alias primitives. Design with these.
- **Spacing & Radius** — a 4-based spacing scale and five radii.

### Colour (semantic → CSS)

| Token | Value | CSS variable |
|---|---|---|
| bg/canvas | #F7F6F3 | `--bg` |
| bg/surface | #FFFFFF | `--paper` |
| bg/subtle | #FAF9F7 | *(inline today)* |
| bg/hover | #F2F0EC | *(inline today)* |
| bg/inverse | #25221E | *(inline today)* |
| text/primary | #201E1B | `--ink` |
| text/secondary | #77736C | `--muted` |
| text/nav | #5E5A54 | *(inline today)* |
| text/tertiary | #A09B92 | *(inline today)* |
| border/default | #E8E5DF | `--line` |
| accent/primary | #D84B25 | `--ember` |
| accent/soft | #FFF0EA | `--soft` |
| status/success fg / bg | #26734D / #EAF5EE | `--green` / `--greenbg` |
| status/warning fg / bg | #98631A / #FFF5DF | `--amber` / `--amberbg` |
| status/info fg / bg | #315E91 / #EDF3FB | `--blue` / `--bluebg` |

Tokens marked *inline today* are hard-coded hex values in `index.html`. Their
Figma code syntax shows the CSS variable name they should get. Promoting them to
real CSS variables is tracked as a design-system debt item (see governance).

**Ember rule:** ember is only for the single primary action on a view, the active
nav item, focus rings, late or overdue figures, and destructive confirmations.
It is never decoration.

### Typography (Inter)

| Style | Size / weight | Use |
|---|---|---|
| Display/H1 | 25 Bold, −4% | Page titles |
| Heading/H2 | 17 Bold, −3% | Dialog titles |
| Heading/H3 | 14 Bold, −2% | Panel titles |
| Stat/Value | 25 Bold, −4% | KPI numbers |
| Body/Default | 14 Regular | Body text |
| Body/Small | 12 Regular | Sub-headings, list text |
| Label/Default | 12 Semi Bold | Buttons, list titles |
| Label/Small | 11 Semi Bold | Field labels, small buttons |
| Caption/Default | 11 Regular | Meta text |
| Caption/Micro | 10 Regular | Tags, dense meta |
| Eyebrow | 10 Extra Bold, +14%, uppercase | Section label above page titles |

### Spacing and radius

Spacing: 4 · 8 · 12 · 16 · 20 · 28 · 40.
Radius: 5 (chips) · 7 (controls) · 10 (cards) · 12 (dialogs) · full (pills, avatar).

### Elevation

- **Shadow/Card** — `0 2 10` ink at 4%. Stat tiles, panels, kanban cards.
- **Shadow/Dialog** — `0 18 50` ink at 18%. Dialogs and the mobile drawer.

### Breakpoints

| Width | Layout |
|---|---|
| ≥ 900px | 220px sidebar, content up to 1500px, 4-column stats |
| 640–899px | Sidebar becomes a slide-out drawer (☰) |
| < 640px | 56px top bar, single column, 16px inputs, dialogs as bottom sheets, tables scroll sideways |

## Components

| Component | Variants / properties | Code |
|---|---|---|
| Button | Style: Primary, Secondary, Danger, Ghost · Size: Default, Large · Label | `.btn`, `.btn.primary`, `.btn.danger` |
| Tag | Tone: Neutral, Success, Warning, Info, Danger · Text | `.tag` |
| Role badge | Role: Admin, Editor, Viewer, Disabled | `.rolebadge` |
| Avatar | Initials | `.avatar` |
| Nav item | State: Default, Hover, Active · Label | `.nav button` |
| Toast | Message | `.toast` |
| Field | Kind: Text, Select, Date, Password · State: Default, Focus, Error · Label, Value | `.field`, `.dlgbody .field` |
| Stat card | Variant: Default, Alert · Label, Value, Caption | `.stat` |
| Task row | State: Open, Done · Title, Meta, When | `.task` |
| Calendar day | State: Default, Today, Selected, Muted · Day | `.day`, `.event` |
| Kanban card | Title | `.kanban-card` |
| Panel | Title, Subtitle, content slot | `.panel`, `.panelhead` |
| Table row | Kind: Header, Row | `table` |
| Dialog | Type: Form, Confirm, Destructive | `dialog()`, `confirmBox()` |
| Top bar | Breadcrumb | `.top` |
| Mobile top bar | Title | `.top` (< 900px) |
| Sidebar | — | `.side` |

### Tag tone mapping

| Status | Tone |
|---|---|
| Backlog, Planned, Paused | Neutral |
| In Progress, Onboarding | Info |
| Internal Review, Client Review | Warning |
| Revision Required, Blocked, Overdue | Danger |
| Approved, Completed, Paid, Live | Success |

### Dialog rules

- Never use the browser's `prompt()`, `confirm()` or `alert()`.
- One dialog does one job. Put all its fields in a single form.
- Mark required fields with `*`. Validate in place and show the message above the footer.
- Destructive confirms use **Danger** with an explicit verb (Delete, Cancel invite, Cancel bill), and **Keep it** as the safe choice.
- Esc and a backdrop click cancel. Focus moves to the first field.

## Writing style

- Sentence case for everything except the eyebrow.
- Buttons say what happens: "Assign task", "Record payment", "Send invite". Avoid "OK" and "Submit".
- Dates as `Thu 17 Dec`. Money in rupees with Indian grouping (`₹1,24,000`).

### Layout, motion and elevation tokens (added in design 1.7.0)

| Token | Desktop / Tablet / Mobile | Code today |
|---|---|---|
| layout/sidebar-width | 220 / 0 / 0 (drawer instead) | `.shell` grid column |
| layout/drawer-width | — / 270 / 270 | drawer CSS |
| layout/topbar-height | 62 / 62 / 56 | `.top` |
| layout/page-gutter | 30 / 22 / 14 | `.content` padding |
| layout/content-max | 1500 | `.content` max-width |
| control/height · touch-target | 36 · 32 / 40 · 40 / 44 · 44 | buttons, inputs |
| control/input-font | 12 / 13 / 16 | inputs (16 stops iOS zoom) |
| breakpoint/min-width | 900 / 640 / 0 | media queries |

| Token | Value |
|---|---|
| motion/duration/fast · base · slow | 150 · 200 · 300 ms |
| motion/toast-visible | 2500 ms |
| motion/easing/standard | cubic-bezier(0.2, 0, 0, 1) |
| z/topbar · nav-shade · drawer · dialog · toast | 5 · 40 · 50 · 60 · 70 |
| border/width/default · selected · priority | 1 · 2 · 4 |
| focus/ring-width | 3 (colour `border/focus`) |

**Dark mode** is design-ready: every semantic colour has a Dark value. To ship it, add a `[data-theme=dark]` block that redefines the CSS variables. Most colours are already variables; the *inline today* ones need converting first.
