---
name: town-register
description: "Logs output in Data Town. Use whenever any employee finishes a piece of work (post, video, script, ad draft, report), hands a job to someone else, or has something for the boss to decide. Writes into the boss's own Supabase Data Town; only logs links and summaries, never keys or personal data."
---

# Log output in Data Town

## When to use
| Situation | Which table |
|---|---|
| Finished a piece of work | drafts |
| Something for the boss to decide (spending, publishing, changing goals) | pending_approvals (always fill in deadline) |
| Scheduling a post | schedule_items |
| A reply draft for a comment / message / review | reply_approvals |
| Handing a job to another employee | agent_activity |
| The boss's to-dos | todos |
| Social or ad stats | social_metrics |

## Golden rules
- Only write **links and summaries**. The work itself goes in the cloud (for example the boss's Google Drive), and the table holds the link.
- Never write keys, passwords, tokens, or personal data such as customers' phone numbers or ID numbers.
- Fill in the status truthfully: if it isn't approved, it's "draft" or "awaiting approval", never "published".
- If Data Town isn't built yet: save what you need to log in memory first, and add it once Data Town exists.

## Steps
1. Use the Supabase connector to insert one row into the boss's "[Company name]-town" project, for example:
```sql
insert into public.drafts (dept, author, title, url, type, status)
values ('Marketing', 'Instagram Writer', '12/1 new product post', '[link to the work]', 'post', 'awaiting approval');
```
   Something waiting for approval:
```sql
insert into public.pending_approvals (asked_by, item, detail, url, deadline)
values ('Ads Specialist', 'New product ad, daily budget [amount], 7 days', 'Goal: traffic; audience: …', '[link]', now() + interval '24 hours');
```
   Handing out a job:
```sql
insert into public.agent_activity (from_agent, to_agent, task) values ('General Manager', 'Instagram Writer', 'Write the 12/1 new product post');
```
2. Read back the row you just wrote to check it worked.
3. Report to your manager: "Logged in Data Town: [table] / [title]".
4. After the boss approves or sends it back, update the status of the same row (for example drafts.status='approved').

## How to check
The row shows up on the dashboard; it contains no keys or personal data.

## What to hand in
The table name, title and status that were logged.
