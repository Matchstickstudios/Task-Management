# MATCHSTICK STUDIOS

# Product Brief --- Studio Operations & Production Management Platform

**Document type:** Product requirements and development brief\
**Product:** Matchstick Studios Operations Platform\
**Version:** 1.0 --- Initial product brief\
**Prepared:** 30 November 2026\
**Audience:** Product designer, developer, technical lead

------------------------------------------------------------------------

## 1. Product overview

Matchstick Studios needs a central operations platform to manage client
accounts, creative production, content calendars, approvals, internal
tasks, team workload and delivery reporting.

The product should replace scattered spreadsheets, manual calendar
updates and disconnected task lists with one structured workspace.

The current local HTML dashboard is a prototype and workflow reference.
The intended product is a robust, responsive, multi-user web application
with a shared database, user access, reliable persistence and a clear
audit trail.

### Product vision

**One workspace. Every client. Every deliverable. Clear ownership.**

The platform should make it easy to answer: - What needs to be
produced? - For which client? - How many creatives and what formats? -
Who owns each task? - What is due today or this week? - What is waiting
for revision or approval? - What is scheduled to publish? - Which work
is delayed or blocked? - What has been delivered to the client?

------------------------------------------------------------------------

## 2. Product goals

1.  Centralize client and account information.
2.  Convert creative quantities into production schedules.
3.  Give the team a reliable calendar for design, revision, approval and
    publishing.
4.  Make every task accountable to one primary owner.
5.  Give the team a weekly Kanban view of work.
6.  Track client approvals, revisions and delivery status.
7.  Show workload and upcoming deadlines.
8.  Preserve all operational data in a shared database.
9.  Make the product simple enough for daily use by a small creative
    studio.
10. Allow future expansion into client collaboration, reporting and
    integrations.

### Success criteria

-   A team member can create a client and configure its content
    commitment without developer support.
-   A production manager can enter quantities and generate a complete
    content schedule.
-   Every generated creative has a client, format, owner, milestone
    dates and status.
-   Team members can see their assigned work and update progress.
-   Management can identify overdue, blocked and approval-pending work
    quickly.
-   Changes made by one authorized user are visible to other authorized
    users.
-   Data remains available after logout, refresh and device changes.

------------------------------------------------------------------------

## 3. Users and permissions

The platform should support role-based access.

### Suggested roles

  -----------------------------------------------------------------------
  Role                                Main access
  ----------------------------------- -----------------------------------
  Admin / Founder                     All clients, projects, tasks,
                                      settings, team, reports and
                                      approvals

  Project / Account Manager           Assigned clients, schedules, tasks,
                                      client review and delivery

  Creative Team                       Assigned creative tasks, assets,
                                      revisions and production statuses

  Performance Marketing               Assigned campaign tasks,
                                      performance data and reports

  Web / Development                   Assigned development tasks,
                                      technical status and delivery

  UI/UX                               Assigned UX tasks, design files,
                                      reviews and handoff

  Viewer / Client (future)            Limited read-only or approval
                                      access to selected client work
  -----------------------------------------------------------------------

Permissions must be configurable. Do not rely only on hiding buttons in
the interface; enforce permissions on the server/API as well.

### Matchstick team ownership reference

  -----------------------------------------------------------------------
  Person                              Primary responsibility
  ----------------------------------- -----------------------------------
  Rohit                               Founder, strategy, sales, growth,
                                      client discovery, proposals,
                                      pricing, client relationships and
                                      strategic approvals

  Akhil                               Creative lead, concepts,
                                      reels/videos, posters, social and
                                      ad creatives, scripts, hooks,
                                      visual direction and creative QA

  Dhanush                             Performance marketing, Meta/Google
                                      Ads, audiences, budgets,
                                      optimization, lead tracking and
                                      reporting

  Ramnath                             Web and digital experience
                                      implementation, websites, landing
                                      pages, technical SEO, tracking,
                                      CRM/WhatsApp integrations and
                                      maintenance

  Hari Krishna                        UI/UX research, user journeys,
                                      wireframes, prototypes, interface
                                      design, UX audits, design systems
                                      and design-to-development handoff
  -----------------------------------------------------------------------

**Ownership principle:** Each task must have one primary owner.
Additional people can be collaborators, but accountability must remain
with one person.

------------------------------------------------------------------------

## 4. Core product modules

### Module A --- Overview dashboard

A single home screen showing the current operating picture.

**Required information** - Active clients. - Active projects. - Total
content planned for the selected period. - Content in production. -
Content awaiting internal review. - Content awaiting client approval. -
Scheduled posts. - Published posts. - Overdue tasks. - Blocked tasks. -
Upcoming deadlines. - Team workload summary.

**Interactions** - Date range filter. - Client filter. - Department
filter. - Owner filter. - Click any metric to open the relevant filtered
list.

### Module B --- Client and account management

Each client should have a dedicated record.

**Client fields** - Client / brand name. - Account type. - Active /
inactive status. - Primary contact name. - Email and phone. - Start date
and contract / cycle dates. - Services included. - Monthly or
cycle-based content commitment. - Static quantity. - Reel quantity. -
Carousel quantity. - Blog quantity. - Cycle length in days. - Calendar
colour. - Instagram URL / handle. - Approved Google Drive folder URL. -
Website URL. - Internal notes. - Account owner.

**Requirements** - Add, edit, archive and restore clients. - Search and
filter accounts. - Store client-specific content rules. - Allow the
account's calendar colour to be changed. - Show account details and its
content/task history. - Avoid hard-coded client names or quantities in
application logic.

### Module C --- Content commitment and batch planner

This is one of the most important features.

The user should be able to select a client, enter the number of
creatives by format and generate the production plan.

**Input fields** - Client. - Cycle start date. - Cycle length. - First
publish date. - Static quantity. - Reel quantity. - Carousel quantity. -
Blog quantity. - Optional campaign / batch name. - Optional owner or
default owner by format. - Optional scheduling rules.

**Expected behaviour** 1. User selects a client. 2. System loads that
client's saved default quantities and cycle settings. 3. User can edit
the quantities for this specific cycle. 4. User selects the cycle start
and publishing anchor date. 5. System calculates the number of content
items. 6. System distributes publish dates across the cycle. 7. System
creates the production milestones for every item. 8. User previews the
generated schedule. 9. User confirms generation. 10. Generated items
appear in the calendar and production pipeline.

**Important:** Provide a preview and confirmation step before creating
records. The system should detect likely duplicate batches and ask the
user before creating duplicates.

### Module D --- Production milestone scheduling

Each content item must have separate milestone dates.

  Milestone        Default timing in current prototype
  ---------------- -------------------------------------
  Design           10 calendar days before publishing
  Revision         6 calendar days before publishing
  Approval         3 calendar days before publishing
  Post / Publish   Calculated publish date

These are initial defaults, not universal rules. The final product
should allow administrators to configure offsets by client and content
format.

**Requirements** - Milestones must be editable individually. - Changing
a publish date should offer to recalculate dependent milestone dates. -
The user should be able to override individual milestone dates. - Show
overdue milestones clearly. - Track completion status separately for
each stage. - Support multiple revision rounds. - Record who submitted,
reviewed, approved or changed a milestone. - Keep a history of date and
status changes.

### Module E --- Content calendar

A calendar showing all production milestones, not only publishing dates.

**Views** - Month. - Week. - Day. - List / agenda.

**Calendar event types** - Design due. - Revision due. - Approval due. -
Publish date. - Optional shoot date. - Optional client meeting /
campaign milestone.

**Calendar behaviour** - Events are colour-coded by client. - Client
colours are customizable. - Filters for client, owner, format, status
and milestone type. - Clicking an event opens the content record. -
Users can edit dates from the record and calendar. - Calendar should
show conflicts and high-volume days. - Support timezone-aware date
handling. - Publishing dates should be visually distinguishable from
internal deadlines.

### Module F --- Content production pipeline

A central table or board of all creative items.

**Content item fields** - Content title. - Client. - Project / campaign
/ cycle. - Format. - Content brief. - Caption / copy. - Primary owner. -
Collaborators. - Priority. - Design date. - Revision date(s). - Approval
date. - Publish date. - Status. - Asset / preview link. - Final asset
link. - Feedback / revision notes. - Reviewer. - Approval history.

**Suggested content workflow** 1. Brief Pending 2. Planned 3. In Design
4. Internal Review 5. Revision Required 6. Client Review 7. Approved 8.
Scheduled 9. Published 10. Blocked

The developer may normalize the exact statuses, but the workflow must
distinguish internal review from client review and approved from
published.

### Module G --- Manual task management

A visible **Assign Task** action should be available from the main
navigation and relevant project pages.

**Task fields** - Task title. - Description. - Client / project. -
Department. - Primary owner. - Collaborators. - Priority. - Start
date. - Deadline. - Status. - Dependencies. - Expected deliverable. -
Reviewer / approver. - Attachments / links. - Notes.

**Task actions** - Create. - Edit. - Assign / reassign. - Add
collaborators. - Change status. - Add comments. - Attach files or
links. - Mark blocked and record reason. - Complete and record
completion date. - View task history.

**Task statuses** - Backlog - Planned - In Progress - Internal Review -
Client Review - Revision Required - Approved - Completed - Blocked

### Module H --- Weekly Kanban board

A weekly board to help the team manage work.

**Default columns** - Backlog - Planned - In Progress - Review -
Completed - Blocked

**Card details** - Task name. - Client / project. - Primary owner. -
Priority. - Deadline. - Department. - Blocker indicator. - Comment /
attachment indicator.

**Interactions** - Drag and drop between columns. - Update status from
card. - Open task details. - Filter by team member, client and
department. - Toggle between My Tasks and All Team Tasks. - Navigate
previous and next week. - Show overdue tasks separately. - Create a task
from the board.

The board should be based on the selected week, not permanently
hard-coded to the current week.

### Module I --- Team workload

Show each team member's workload.

**Information** - Tasks assigned. - Tasks in progress. - Tasks due this
week. - Overdue tasks. - Blocked tasks. - Completed tasks. - Workload by
client and department.

A future version can add estimated hours and capacity planning. Do not
treat task count alone as a precise measure of workload.

### Module J --- Approved content and asset library

A centralized view of final and approved work.

**Requirements** - Client-level approved Drive folder link. - Individual
content asset link. - Preview / thumbnail where supported. - Content
format. - Approval status. - Publish status and date. - Search and
filters. - Clear distinction between draft, approved and published
assets.

The platform should initially support Drive links. Direct Drive
integration and file synchronization can be a later phase.

### Module K --- Performance and delivery reporting

A reporting area for internal review and client delivery.

**Initial reporting** - Planned vs published content. - Deliverables
completed by client. - Delayed content. - Approval turnaround. -
Revision count. - Task completion by owner. - Campaign performance
fields entered by the performance team.

**Future integrations** - Meta Ads. - Google Ads. - GA4. - Google Tag
Manager. - CRM / lead data.

The first release can support manual data entry and CSV export. Do not
make the MVP dependent on external API integrations.

------------------------------------------------------------------------

## 5. Special client rule: Cocoon Ventures

Cocoon Ventures uses a 45-day content cycle.

**Saved default configuration** - Cycle length: 45 days. - Static posts:
2. - Reels: 3. - Carousels: 6. - Blogs: 3 per cycle.

The 3 blogs are additional to the 11 social creatives.

**Default generated total:** 14 content records per cycle (11 social
creatives + 3 blogs).

The user must be able to change quantities for a particular cycle
without permanently changing the account defaults, unless they
explicitly choose "Save as new client default".

This rule must be stored as client configuration, not hard-coded as a
one-off exception in the scheduling engine.

------------------------------------------------------------------------

## 6. Existing planning baseline

Use these values as initial seed data, subject to confirmation by
Matchstick before production launch.

  Account                         Commitment   Static   Reels   Carousel   Blogs
  -------------------- --------------------- -------- ------- ---------- -------
  Blaze Pack 2                            11      TBD     TBD        TBD     TBD
  Matchstick Studios                      11      TBD     TBD        TBD     TBD
  SYD                                     11      TBD     TBD        TBD     TBD
  HESH                                    11      TBD     TBD        TBD     TBD
  Joyshine                                11      TBD     TBD        TBD     TBD
  Ninja House                             11      TBD     TBD        TBD     TBD
  GreenTree Reality                        8        4       3          1     TBD
  Cocoon Ventures        11 social + 3 blogs        2       3          6       3

The five in-house accounts have 11 posts each; their format splits
remain to be entered.

**Data validation note:** The earlier operating baseline referenced 74
posts across seven accounts, while the account list above contains eight
named rows when Blaze Pack 2 is included. Confirm the active account
list and reporting total with Matchstick before using this as a
financial or client-facing KPI. The product must calculate totals from
active account records rather than hard-code 74.

------------------------------------------------------------------------

## 7. Workflow and ownership model

### End-to-end workflow

1.  **Discovery & Strategy --- Rohit**
    -   Client discovery.
    -   Business goals.
    -   Scope and deliverables.
    -   Campaign direction.
    -   Client expectations and approvals.
2.  **Experience & Creative Planning --- Hari + Akhil**
    -   UX and digital experience planning.
    -   Content concepts and visual direction.
    -   Creative requirements.
    -   Rohit validates strategic direction.
    -   Dhanush contributes ad format and performance requirements.
3.  **Production & Development --- Functional owners**
    -   Akhil: creative production.
    -   Hari: UX/UI design.
    -   Ramnath: development and implementation.
    -   Dhanush: campaign setup and performance marketing.
    -   Rohit: coordination and client communication.
4.  **Internal QA**
    -   Each functional owner checks their own deliverable.
    -   Reviewer and approval owner are recorded.
5.  **Client Review**
    -   Feedback is recorded against the relevant deliverable.
    -   Revisions are assigned to an owner.
    -   Approval is recorded before publishing or delivery.
6.  **Launch & Optimization**
    -   Publish / launch.
    -   Performance review.
    -   Improvements and next cycle planning.

### Ownership logic

The product may suggest an owner based on task category, but a user must
confirm the primary owner.

  -----------------------------------------------------------------------
  Task category                       Suggested owner
  ----------------------------------- -----------------------------------
  Strategy, onboarding, proposals,    Rohit
  client direction                    

  Reels, posters, social creatives,   Akhil
  scripts, ad creative                

  Meta / Google Ads, audience,        Dhanush
  budget, optimization                

  Website build, integrations,        Ramnath
  technical SEO, tracking             
  implementation                      

  Wireframes, user journeys, UX       Hari Krishna
  audits, interface design            
  -----------------------------------------------------------------------

The owner recommendation must remain editable and must not silently
assign work.

------------------------------------------------------------------------

## 8. Future feature list and roadmap

### P0 --- Essential for first production release

These features are required for the platform to replace the prototype.

1.  Authentication and secure user accounts.
2.  Role-based permissions.
3.  Shared database and multi-device synchronization.
4.  Client and account management.
5.  Configurable content quantities and cycle rules.
6.  Batch production scheduler with preview and duplicate detection.
7.  Design, revision, approval and publish milestones.
8.  Month / week / day content calendar.
9.  Client-specific calendar colours.
10. Content production pipeline.
11. Manual task assignment.
12. Weekly Kanban board.
13. Team and client filters.
14. Task and content activity history.
15. Data export and backup.
16. Responsive desktop and mobile layouts.

### P1 --- Workflow improvements

1.  Drag-and-drop Kanban.
2.  Comments and internal discussions on tasks.
3.  Multiple revision rounds.
4.  Client approval workflow.
5.  File attachments and asset previews.
6.  Notifications for approaching deadlines.
7.  Overdue and blocked task alerts.
8.  Recurring tasks.
9.  Task dependencies.
10. Workload and capacity planning.
11. Calendar conflict detection.
12. CSV / Excel exports.
13. Custom workflow statuses.
14. Batch editing and batch cancellation.
15. Audit log and restore capability.

### P2 --- Integrations and automation

1.  Google Drive integration for folder and asset browsing.
2.  Google Calendar integration.
3.  Meta Ads reporting integration.
4.  Google Ads reporting integration.
5.  GA4 and conversion tracking data.
6.  WhatsApp notifications or approved messaging integration.
7.  Email notifications and approval links.
8.  CRM and lead pipeline integrations.
9.  Social publishing integrations where platform permissions allow.
10. Automated weekly performance summaries.

### P3 --- Advanced studio management

1.  Client-facing portal.
2.  Client approval and feedback directly on creative previews.
3.  Creative version comparison.
4.  Creative testing library and performance tagging.
5.  Estimated hours and time tracking.
6.  Profitability and retainer tracking by client.
7.  Resource planning and capacity forecasting.
8.  AI-assisted brief generation and task breakdown.
9.  AI-assisted content calendar suggestions.
10. Automated reporting and delivery packs.
11. Multi-workspace / multiple-brand support.
12. Custom fields and configurable dashboards.

**Roadmap note:** P0 is the minimum usable product. P1--P3 should be
estimated and scheduled separately rather than bundled into the first
release.

------------------------------------------------------------------------

## 9. Non-functional and technical requirements

### Architecture

-   Responsive web application.
-   Shared backend and relational database.
-   Secure authentication.
-   Role-based authorization.
-   API-based frontend/backend separation.
-   Modular services for clients, content, tasks, calendars and
    reporting.
-   Environment-based configuration for development, staging and
    production.

### Data integrity

-   No silent overwrites.
-   Confirmation before destructive actions.
-   Soft delete / archive for important records.
-   Audit history for changes to owners, dates, approvals and statuses.
-   Database backups and restore procedure.
-   Validation for required fields and date ranges.
-   Duplicate detection for generated batches.

### Usability

-   Fast, uncluttered interface.
-   Clear status colours and labels.
-   Responsive on laptop, tablet and mobile.
-   Keyboard-accessible controls.
-   Search and filtering across major modules.
-   Useful empty states and error messages.
-   Consistent date and timezone handling.

### Security

-   Secure password/session management or trusted identity provider.
-   Server-side permission checks.
-   HTTPS.
-   Input validation and sanitization.
-   Secure handling of client contact information and links.
-   Audit logging for important actions.
-   Backups and documented recovery procedure.

### Performance

-   Calendar and task lists should remain responsive as records grow.
-   Paginate or virtualize large lists.
-   Avoid loading all historical assets at once.
-   Use background jobs for heavier integrations and scheduled
    notifications.

------------------------------------------------------------------------

## 10. Suggested core data entities

The developer should propose the final schema, but the product will
likely need:

-   User
-   Role / Permission
-   Team Member
-   Client
-   Client Contact
-   Service / Retainer
-   Content Cycle
-   Content Batch
-   Content Item
-   Content Milestone
-   Content Revision
-   Approval
-   Asset / Attachment
-   Project / Campaign
-   Task
-   Task Comment
-   Task Dependency
-   Task Activity
-   Notification
-   Calendar Event
-   Performance Snapshot
-   Integration Connection
-   Audit Log

Important relationships: - A client has many projects and content
cycles. - A content cycle has one or more batches. - A batch contains
many content items. - A content item has multiple milestones, revisions
and assets. - A task belongs to a client/project where relevant and has
one primary owner. - A user can be assigned to many tasks. - A client
can have one calendar colour used by its calendar events.

------------------------------------------------------------------------

## 11. Key acceptance criteria

The first production release should not be considered complete until
these scenarios work:

### Client setup

-   Admin creates a client.
-   Admin enters format quantities and cycle length.
-   Admin sets the client colour and social / Drive links.
-   Client details remain after logout and login on another device.

### Cocoon scheduling

-   Selecting Cocoon loads a 45-day cycle and 3 blog defaults.
-   The 2 static, 3 reel and 6 carousel defaults are loaded.
-   User can preview 14 records before confirmation.
-   System creates all four milestone dates per record.
-   User can edit dates without losing the original batch context.
-   Generating the same batch again triggers duplicate warning.

### Calendar

-   Design, revision, approval and publishing milestones appear on their
    dates.
-   Events use the correct client colour.
-   Filters work by client, owner, format and milestone.
-   Selecting an event opens the correct content record.

### Task assignment

-   User creates a task with owner, priority, dates and deliverable.
-   One primary owner is mandatory.
-   Owner suggestion can be changed.
-   Task is visible in the correct task views.
-   Status updates are saved and reflected for other users.

### Weekly Kanban

-   User can select a week.
-   Tasks appear based on start date or deadline.
-   User can move tasks between statuses.
-   Filters work by owner, client and department.
-   Overdue and blocked tasks are identifiable.

### Data and security

-   Data persists after logout/login and across devices.
-   Users cannot access records outside their permissions.
-   Important edits are recorded in activity history.
-   Export and restore procedures are tested.

------------------------------------------------------------------------

## 12. Suggested delivery phases

  -----------------------------------------------------------------------
  Phase                               Deliverable
  ----------------------------------- -----------------------------------
  Phase 1 --- Discovery               Confirm workflows, user roles, data
                                      model and scope

  Phase 2 --- UX/UI                   Sitemap, user flows, wireframes and
                                      high-fidelity screens

  Phase 3 --- Foundation              Authentication, database,
                                      permissions and client setup

  Phase 4 --- Production              Content cycles, batch scheduler,
                                      milestones and calendar

  Phase 5 --- Task management         Manual tasks, team workload and
                                      weekly Kanban

  Phase 6 --- Reporting               Overview dashboard, reports and
                                      exports

  Phase 7 --- QA & launch             Testing, migration, training,
                                      backup and deployment

  Phase 8 --- Enhancements            P1--P3 roadmap features
  -----------------------------------------------------------------------

The developer should provide estimates, dependencies, assumptions and
risks for each phase.

------------------------------------------------------------------------

## 13. Questions for the developer to answer

Please include these in the proposal:

1.  What technology stack do you recommend and why?
2.  Where will the application and database be hosted?
3.  How will authentication and permissions work?
4.  How will shared data sync across users and devices?
5.  How will batch scheduling and duplicate detection be implemented?
6.  Can milestone offsets be configured by client and content format?
7.  How will client approval and revision history be tracked?
8.  How will Google Drive and future integrations be handled?
9.  What backup and restore process will be provided?
10. What is the estimated timeline and cost for P0?
11. What is excluded from the initial quote?
12. What maintenance, support and hosting costs recur after launch?
13. Will Matchstick own the source code, database and deployment
    accounts?
14. What documentation and handover will be delivered?

------------------------------------------------------------------------

## 14. Scope boundaries for the first release

To protect the MVP timeline, do not include every future idea in the
initial build.

**Must build now:** shared data, users/permissions, clients, content
cycles, batch scheduling, milestone calendar, production pipeline,
manual tasks, weekly Kanban, basic workload and data export.

**Can follow later:** direct social publishing, deep ad platform
integrations, WhatsApp automation, AI features, client portal,
profitability, time tracking and advanced creative analytics.

The first release should make the studio's daily work reliable before
adding advanced automation.

------------------------------------------------------------------------

## 15. Product principle

Matchstick Studios works with one team and clear ownership.

The platform should reflect that principle in every screen:

-   One primary owner per task.
-   Clear deliverables.
-   Visible deadlines.
-   Separate internal and client approvals.
-   Traceable revisions.
-   A shared view of the work.
-   No hidden or lost tasks.

**MATCHSTICK STUDIOS --- ONE TEAM. CLEAR OWNERSHIP. ONE SHARED GOAL.**
