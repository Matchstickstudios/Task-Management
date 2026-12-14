# User guide by role

How to use the Matchstick Production System as an **Admin**, **Editor** or
**Viewer**, and what **No access** means. Every screen mentioned here is drawn in
the [Figma file](https://www.figma.com/design/ezbPRCSOwaghjYKTFhGxAm) (pages
*Screens — Desktop* and *Screens — Mobile*). Each screen's number, such as
`08`, matches the frame name in Figma.

**Live app:** https://taskmanagement.matchstickstudios.in

---

## 1. How access works

Everyone signs in with an email and password. There is no public sign-up: an
admin invites you, and the invite sets your role.

| Role | Shown as | Who it's for | In one line |
|---|---|---|---|
| Admin | Admin | Founder / studio lead | Sees and changes everything, including Clients (billing) and Users & access |
| Editor | Editor | Team members: creative, UI/UX, performance, development | Runs day-to-day production |
| Viewer | Viewer | Clients, observers, new joiners | Reads everything they're allowed to see; changes nothing |
| Disabled | No access | Removed accounts | Can sign in, but sees only the "No access" card |

Each page has one of three access levels: **Hidden**, **View** or **Edit**.

1. Your **role** sets the defaults (table below).
2. An admin can **override** any page for you alone, from *Users & access → Customise*.
3. Some pages only show information and have nothing to edit, such as the Status board, Social handles and Team workload. On those pages, View is the highest level.
4. **The database enforces this**, not only the screen. If someone tries to save a change without Edit access, the server rejects it.

### Default access by role

| Page | Admin | Editor | Viewer |
|---|---|---|---|
| Overview | View | View | View |
| Status board | View | View | View |
| Content calendar | Edit | Edit | View |
| Daily task queue | Edit | Edit | View |
| Account setup | Edit | Edit | View |
| Social handles | View | View | View |
| Approved content | View | View | View |
| Production pipeline | Edit | Edit | View |
| UI/UX planner | Edit | Edit | View |
| Performance tracker | Edit | Edit | View |
| Development tracker | Edit | Edit | View |
| Team workload | View | View | View |
| Weekly planner | Edit | Edit | View |
| Reports & delivery | View | View | View |
| Links & settings | Edit | Edit | View |
| Clients (contracts, billing) | Edit | Hidden | Hidden |
| Users & access | Edit | Hidden | Hidden |

Admins can change the Editor and Viewer defaults for the whole team. On *Users &
access*, use the role defaults table.

---

## 2. Getting in (everyone)

| Step | What you see | Screen |
|---|---|---|
| 1. You get an invite email from the studio | Email from the studio domain, with a link | — |
| 2. Click the link | **Create your password**: "Welcome. You have been invited as Editor…" Enter your full name, a new password and the same password again | `22`, mobile `M5` |
| 3. Press **Save password and continue** | You land on the Overview | `01` |
| Next time | **Sign in** with your email and password. The eye icon (Show) lets you check what you typed | `00` |
| Forgot your password | Type your email, then **Forgot password?** → "If that email has an account, a reset link is on its way." The link opens **Choose a new password** | `24` |
| Wrong password | A red message appears under the card. Try again or reset | `25` |
| Your role is *No access* | **No access** card: "Ask an admin to turn it on." Use **Check again** after the admin has changed your role | `23`, `M12` |

**Tips**

- The invite link must be opened on the same domain, `taskmanagement.matchstickstudios.in`. If a link opens a different address, ask the admin to resend it.
- On a phone, the menu is behind the **☰** button at the top left. Forms open as sheets that slide up from the bottom.
- The pill in the top bar shows whether your work is saved: **Live · synced** means it is.

---

## 3. Admin guide

You own the workspace: who can get in, what they can do, client contracts and
billing.

### Daily

| Task | Where | How |
|---|---|---|
| Check what's late or blocked | Overview `01` → Status board `03` | Click any red number to jump to the list behind it |
| Assign work | **+ Assign task** in the top bar (every page) `07` | Pick the task, client, owner, priority and deadline. The owner sees it in their tracker and in the Daily task queue |
| Approve content | Production pipeline `10` | Move an item from *Client review* to *Approved*. It then shows in Approved content `12` |

### People and access — *Users & access* `05`

1. **Invite:** enter an email, choose a role and press **Send invite**. The person gets an email to set a password. Pending invites can be re-sent (**Resend email**) or withdrawn (**Cancel invite**).
2. **Change a role:** use the role dropdown on the person's row. You can't change your own role. To remove someone without deleting their history, set their role to *No access*.
3. **Per-person access:** press **Customise** on a row `21`. Each page has *None / View / Edit*. The person's row then shows a tag like *2 custom*. **Reset to role defaults** clears all of their overrides.
4. **Role defaults:** the table on the right sets Editor and Viewer access for everyone at once. A per-person override still wins.

### Clients and billing — *Clients* `04`, `20`

- **+ Add client** creates the client and its account in one step. The client's name, type and colour then appear on the calendar and the content pages.
- Open a client to edit its status (Live / Onboarding), contact, monthly fee, billing day, contract dates and contract link.
- **Billing history:** **Add bill** for a month; **Record payment** for full or partial payments; **Cancel** a bill that was raised by mistake (you'll be asked to confirm).
- Bills created after the billing day get a 7-day grace period, so they don't start out overdue.
- Overdue and outstanding totals show at the top of the Clients page.

### Admin rules of thumb

- Give people the lowest role that lets them do their job. Raise one page with an override rather than making someone an Admin.
- Clients who watch progress should be **Viewers**. They never see billing or Users & access.
- Never share the Supabase service-role key. The app doesn't need it.

---

## 4. Editor guide

You make and move the work. By default you can edit every production page, and
you can see but not change the Status board, Social handles, Approved content,
Team workload and Reports.

### Your day

| When | Do this | Screen |
|---|---|---|
| Start of day | Open **Daily task queue**. It lists every milestone due today (design, revision, approval, publish), plus overdue work | `08`, `M6` |
| While working | Tick a task when it's done. Everyone sees the change straight away | `08` |
| New content | **Production pipeline → + Create content item**, or ask for a batch from Account setup | `10` |
| Move work forward | Change an item's **Status**: Brief pending → In production → Internal review → Client review → Approved → Published | `10`, `M7` |
| Department work | Use your tracker: UI/UX planner (Hari Krishna), Performance tracker (Dhanush), Development tracker (Ramnath) | `13`–`15` |
| Plan the week | **Weekly planner**: columns by status (drag-and-drop is planned) | `06` |
| Before you finish | Make sure late items have a new date or are marked **Blocked**, with a reason | `03` |

### Setting up a month (Account setup `09`)

1. Check the account's posts per month and its format mix (Static / Reels / Carousel / Blogs). Check its **calendar colour** too.
2. In the **Batch scheduler**, choose the account, the cycle start and the cycle length. For example, Cocoon uses a 45-day cycle with 3 blogs.
3. Press **Generate**. Dated content items appear in the calendar and the pipeline. If that cycle already exists, you'll get a warning before duplicates are made.

### Good habits

- **One owner per task.** Reassign it rather than adding a second owner.
- Put the Drive or Figma link in **Asset / link**, so Approved content and Reports can show it.
- If you see *"Someone else just changed the workspace. Latest version loaded, please redo your last change."*, nobody's work was overwritten. Just redo your last change.

---

## 5. Viewer guide

You can see production progress, but you can't change anything. Fields look
normal but are locked, and there are no edit buttons.

| You want to know… | Look at |
|---|---|
| What's being made this month, and how far along it is | Overview `01` |
| What's due, waiting for approval, late or publishing soon | Status board `03`. Filter by client or owner |
| When each post publishes | Content calendar `02` (colours show the account) |
| Which content is approved and where the files are | Approved content `12` |
| What's been delivered | Reports & delivery `17` |
| What you can access | My profile `19` → *Your access* |

Need to change something? Ask an admin to give you Edit on that page. They
don't need to change your whole role.

---

## 6. No access

Your account exists, but an admin has set your role to *No access*. You'll see the **No access** card after signing in.
Contact an admin. Once they turn your access on, press **Check again**.

---

## 7. FAQ

**I clicked the invite link and it asked me to sign in.** The link may have
expired or been used already. Ask the admin to press **Resend email** on your invite.

**I can see a page but can't type in it.** You have View on that page. Check
*My profile → Your access*.

**A page is missing from my menu.** It's Hidden for your role. Clients and
Users & access are for admins only.

**My change disappeared.** Someone else saved at the same moment. The app
loaded their version instead of overwriting it. Redo your change.

**The app looks out of date after a release.** Do a hard refresh
(Cmd + Shift + R on Mac, Ctrl + Shift + R on Windows). The host can cache pages
for up to 10 minutes.
