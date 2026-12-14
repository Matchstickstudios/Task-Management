# Design management

How design work is tracked, handed off and checked for the Matchstick Production
System. The live version of this page is the **Design management** page in
[Figma](https://www.figma.com/design/ezbPRCSOwaghjYKTFhGxAm).

**Design owner:** Hari Krishna (UI/UX & Strategy Lead) · **Build owner:** Ramnath · **Sign-off:** Rohit

## 1. Screen status

| Status | Meaning |
|---|---|
| Shipped | Designed, built and live. The design matches production |
| Ready for dev | Design approved and specs complete; waiting to be built |
| In design | Work in progress; don't build from it |
| Design-ready | A token or theme exists in Figma but isn't in the code yet (for example Dark mode) |

## 2. Screen inventory

### Desktop (1440 × 900+, page *Screens — Desktop*)

| # | Screen | Role | Status |
|---|---|---|---|
| 00 | Sign in | Everyone | Shipped |
| 01 | Overview | Everyone | Shipped |
| 02 | Content calendar | Everyone (edit: Admin, Editor) | Shipped |
| 03 | Status board | Everyone | Shipped |
| 04 | Clients | Admin | Shipped |
| 05 | Admin dashboard (Users & access) | Admin | Shipped |
| 06 | Weekly planner | Everyone (edit: Admin, Editor) | Shipped (drag-and-drop in design) |
| 07 | Assign task (dialog) | Admin, Editor | Shipped |
| 08 | Daily task queue | Everyone | Shipped |
| 09 | Account setup + Batch scheduler | Everyone (edit: Admin, Editor) | Shipped |
| 10 | Production pipeline | Everyone | Shipped |
| 11 | Social handles | Everyone | Shipped |
| 12 | Approved content | Everyone | Shipped |
| 13 | UI/UX planner | Everyone | Shipped |
| 14 | Performance tracker | Everyone | Shipped |
| 15 | Development tracker | Everyone | Shipped |
| 16 | Team workload | Everyone | Shipped |
| 17 | Reports & delivery | Everyone | Shipped |
| 18 | Links & settings | Everyone | Shipped |
| 19 | My profile | Everyone | Shipped |
| 20 | Client editor + billing history | Admin | Shipped |
| 21 | Per-person access (dialog) | Admin | Ready for dev (today an inline panel) |
| 22 | Create your password | Invited users | Shipped |
| 23 | No access | Disabled accounts | Shipped |
| 24 | Reset link sent | Everyone | Shipped |
| 25 | Sign-in error | Everyone | Shipped |
| 26 | Loading skeleton | Everyone | Ready for dev |
| 27 | Empty states | Everyone | Ready for dev |
| 28 | Errors, conflicts & toasts | Everyone | Partial: toasts (including the conflict message) are shipped; persistent banners are ready for dev |
| 29 | Overview — Dark mode | Everyone | Design-ready |

### Mobile (375 × 812, page *Screens — Mobile*)

| # | Screen | Status |
|---|---|---|
| M1 | Overview | Shipped |
| M2 | Content calendar | Shipped |
| M3 | Navigation drawer | Shipped |
| M4 | Assign task (bottom sheet) | Shipped |
| M5 | Sign in | Shipped |
| M6 | Daily task queue | Shipped |
| M7 | Production pipeline (cards) | Ready for dev (today a sideways-scrolling table) |
| M8 | Clients (cards) | Ready for dev (today a sideways-scrolling table) |
| M9 | Users & access (list) | Ready for dev (today a sideways-scrolling table) |
| M10 | My profile | Shipped |
| M11 | Empty & error states | Ready for dev |
| M12 | No access | Shipped |

## 3. Prototype

Press **Present** on *Screens — Desktop*. There are four starting points:

| Flow | Starts at | Covers |
|---|---|---|
| Sign in → workspace | 00 Sign in | Sign in → Overview → Today's tasks |
| Invite → first sign-in | 22 Create password | Set a password → Overview |
| Workspace tour | 01 Overview | Every sidebar link on every screen goes to its page. **+ Assign task** opens the dialog |
| Admin · clients & billing | 04 Clients | Client row → Client editor → Save / Close |

## 4. Handoff rules

1. **Build only from frames marked Ready for dev.** If a frame is still In design, ask Hari Krishna first.
2. **Use tokens, never raw values.** In Dev Mode each Figma variable shows its CSS name (for example `var(--ember)`). If a token says *inline today*, add the CSS variable when you touch that code.
3. **Components map to classes.** Each component's description names its CSS class (Button → `.btn`, Tag → `.tag`, Dialog → `dialog()`).
4. **Responsive behaviour comes from the Layout modes.** Switch a frame between Desktop, Tablet and Mobile to see the sidebar, gutter, control height and input font size change.
5. **Copy is final in Ready-for-dev frames.** Any change to wording goes back through design.
6. **After building, set the screen to Shipped** in this file and on the Figma page, and bump the version (see [versioning.md](versioning.md)).

## 5. Design QA checklist

Run this before a screen is marked Shipped:

**Visual**
- [ ] Colours, radii and spacing come from tokens; no stray hex values
- [ ] Type uses the text styles (H1 25, H3 14, Body 14, Caption 11…)
- [ ] Matches Figma at 1440, 900 and 375 widths

**Interaction**
- [ ] Every action gives feedback: a toast on success, a banner or message on failure
- [ ] Destructive actions ask first with a red confirm card
- [ ] Dialogs close with Esc and Cancel, and focus the first field when they open
- [ ] On phones, dialogs open as bottom sheets

**Access and roles**
- [ ] Tested as Admin, Editor and Viewer
- [ ] View-only users see locked fields and no edit buttons
- [ ] Hidden pages don't appear in the menu

**Accessibility (WCAG 2.1 AA)**
- [ ] Text contrast is at least 4.5:1 (secondary text #77736C on white passes at 4.7:1)
- [ ] Touch targets are at least 44px on mobile (the `control/touch-target` token)
- [ ] Inputs are 16px on mobile, so iOS doesn't zoom
- [ ] Every input has a visible label; status is never shown by colour alone (tags have text)
- [ ] Keyboard: Tab order follows the layout, and focus is visible (`border/focus` ring)

**States**
- [ ] Empty, loading, error, conflict and permission-limited states are designed and built
- [ ] Long names and large numbers truncate cleanly

## 6. Token structure

Tokens live as Figma variables in eight collections. The full list, with values
for each mode and the CSS name, is on the Figma **Tokens** page.

| Collection | Modes | What's in it |
|---|---|---|
| Primitives | Value | Raw colours (neutral, ember, green, amber, blue, dark). Hidden from pickers |
| Color | Light · Dark | Semantic colours: bg, text, border, accent, status, focus, scrim |
| Spacing & Radius | Value | spacing xxs–2xl (4–40), radius sm–full |
| Typography | Value | Font family, sizes 2xs–display, weights, tracking. Bound to every text style |
| Layout | Desktop · Tablet · Mobile | Sidebar, drawer, top bar, gutters, grid gap, control height, touch target, input font, dialog widths, breakpoints |
| Motion | Value | Durations 100–300ms, toast time 2.5s, easing curves |
| Elevation | Value | z-index (top bar 5 … toast 70), shadow values, border widths, focus ring, opacity, blur |
| Component | Value | Aliases for buttons, inputs, cards, dialogs, tags, nav, calendar and toast |

## 7. Rituals

| When | What | Who |
|---|---|---|
| Every Monday | Review the screen inventory; move items between statuses | Hari Krishna, Ramnath |
| Before each MINOR release | Design QA checklist on every changed screen | Hari Krishna |
| Each release | Save a Figma named version with the same number as the code | Hari Krishna |
| Monthly | Token and component audit: unused components, detached instances, raw values | Hari Krishna |
