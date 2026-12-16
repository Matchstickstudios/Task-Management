# Content calendar: plans, assignments, comments and email

Version 1.8.0. This guide covers importing a client's content plan, assigning the work, and how people are told about it.

## 1. One-time setup (admin)

Run these once in Supabase. Open **SQL Editor**, then **New query**.

1. **Update the database.** Paste all of `supabase/schema.sql` and click **Run**. It is safe to run again. It adds:
   - the `members()` list used for assigning work,
   - the `item_comments` table (comments and Drive links),
   - the `notifications` table, which sends the emails.
2. **Turn on email.** Run this as a separate query. Put in your own Resend API key, and a sender on a domain you have verified in Resend:

   ```sql
   select vault.create_secret('re_your_resend_api_key', 'resend_api_key');
   select vault.create_secret('Matchstick Tasks <tasks@matchstickstudios.in>', 'notify_from');
   ```

   - The key is the same kind of key as the SMTP password used for invite emails. You can make a new one in Resend under **API Keys**.
   - Keep the key out of `schema.sql` and out of Git.
   - To change a value later, run `select vault.update_secret(id, 'new value') from vault.secrets where name = 'resend_api_key';` (use `'notify_from'` for the sender).

**What happens before email is turned on**
- Notifications are still saved, marked `not configured`.
- Admins see a note when one is skipped.

**Checking email**
- Run `select created_at, subject, email_status from notifications order by created_at desc limit 20;` to see recent emails.
- For the provider's response, run `select * from net._http_response order by created desc limit 20;`.

## 2. Import a plan (admin)

1. Open **Content calendar** and click **Import plan (PDF)**.
2. Pick the plan PDF.
3. Check the preview:
   - **Account:** matched by name. If no account matches, a new one is created.
   - **Plan name:** taken from the PDF's header.
   - **Days before publishing:** sets the Design, Revision and Approval dates. The defaults are 10, 6 and 3. Post is the publish date.
   - **Filters:** show only some pieces by format, pillar, person or a search on code and title.
   - **Assigning:** tick pieces (the box in the header ticks all shown), tick the steps, pick a person and click **Assign ticked**. You can also pick a person in each step's column on any row. New pieces start with Akhil (Design, Revision), Rohit (Approval) and Dhanush (Post).
   - **Leaving pieces out:** untick **Import** on a row, or tick rows and click **Leave out ticked**.
   - **Fixing:** edit dates, times and titles in the table. Titles that are cut off in the PDF are highlighted.
4. Click **Import plan**. The calendar jumps to the plan's first month.

Each person gets **one** email listing everything assigned to them.

**Importing a revised plan.** Import it again with the same account and plan name. Pieces are matched by their code (01, B1 …).
- Dates and briefs are updated.
- Status and comments are kept. People are kept too, unless you changed them in the preview.
- A title you fixed by hand is kept when the new PDF still cuts it off.

**What the importer reads.** It reads plans built from the same template as the Harmony Living planner:
- a list of pieces, one per line, such as `Sat 5 Dec  01 · Carousel · Meet Harmony Living`;
- month grids with post times and markers (Start, Review, holidays, End);
- a pillars page listing piece codes, such as `01 · 04 · 05 · B3`;
- one page per piece with a date line, such as `Saturday · 5 December 2026 · 7:30 PM`, followed by Objective, Funnel, Hook, an outline, Caption, CTA, hashtags and Visual.

A PDF in another layout shows "No pieces found". Add those items with **+ Add content** instead.

**Removing a plan.** Click **Remove** on the plan's card above the calendar. You can either:
- remove the plan and its items, or
- remove only the plan and its markers, keeping the items.

## 3. Work with an item

Click any item on the calendar, in the day list or in **Production pipeline** (↗) to open its details.

| Part | Who can change it |
|---|---|
| Status and post time | Anyone with edit on Content calendar or Production pipeline |
| Dates and assignee for Design, Revision, Approval and Post | Same |
| Brief (objective, hook, outline, caption, CTA, hashtags, visual) | Same |
| Delete item | Same |
| Drive links and comments | Everyone with access, including view-only |

- **Drive links:** click **+ Drive link** and paste a Google Drive, Docs, Sheets or Slides link. Only `https://` links are accepted. Anyone who already has access to the file in Google can open it.
- **Comments:** type `@Name` to email a teammate who isn't assigned. Press ⌘/Ctrl + Enter to post.

## 4. Filter and assign in bulk

**Account tabs** run across the top of the page: All accounts, then one tab per account. Each shows how many items have open steps, and an amber count for overdue ones. Pick a tab to see only that account's plans, calendar and items.

**Filters** sit above the calendar grid: Person (everyone, me, unassigned or one person), Format, Step and Status (open, overdue, done). They apply to the grid, the day list and the list below.

**Items and assignments** is the list under the calendar. Choose this month, upcoming or all dates. Tick items, then:
- **Assign:** tick one or more steps, pick a person (or Unassigned) and click **Assign**.
- **Status:** set every ticked item to one status.
- **Move dates:** move all four dates by a number of days (use a minus number to move earlier).
- **Delete:** remove the ticked items.

Each person gets one email listing what changed for them.

**Add content** asks for the format (including Blog), post time, status and a person for each step.

**Assign task** (top bar) lets you tick one or more people from a list you can filter by name, role or team. Each ticked person gets their own copy of the task and an email.

## 5. Who gets an email

| Event | Who is emailed |
|---|---|
| Plan imported | Each assignee: one email listing all their steps |
| Someone is assigned a step | The new assignee |
| A step is moved to someone else | The person who had it |
| An assigned step's date changes | Its assignee |
| Status moves to the next step | The assignee of the step that is now next |
| Comment or Drive link added | Everyone assigned to the item, plus anyone @mentioned |
| Item or plan removed | Everyone assigned to the removed items |

- Nobody is emailed about their own change.
- Each email links straight to the item in the app.

## 6. My work

**My work** in the sidebar lists every step assigned to you, grouped as:
- Overdue
- Today
- Next 7 days
- Later
- Done

The red number in the sidebar counts open steps due within 7 days. Admins can pick anyone from the menu at the top right to see their list.

In the calendar, set **Person** to **Me** to hide everyone else's work. Steps assigned to you are outlined.

## 7. Where the data lives

| Data | Where | Who can read it |
|---|---|---|
| Items (dates, assignees, brief) | `workspace.data.items` | All members |
| Imported plans and their markers | `workspace.data.plans` | All members; only admins can change them |
| Comments and Drive links | `item_comments` | All members; authors and admins can delete them |
| Notifications | `notifications` | The recipient, the sender and admins |
