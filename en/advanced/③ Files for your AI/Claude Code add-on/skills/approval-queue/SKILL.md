---
name: approval-queue
description: "The approval list. Use when the General Manager or Personal Assistant puts together \"what needs the boss's approval today\", or when the boss asks \"what do I need to decide?\". Gathers drafts, schedules, replies and spending waiting for approval from Data Town, gives the boss one list to tick, and tracks deadlines."
---

# Approval list

## Golden rules
- It only counts as approved when the boss says so personally. Another employee passing it on doesn't count.
- Every item must say clearly: what it is, how much it costs, and when it's due.
- What happens if there's no reply by the deadline: [Change this: for example "no reply in 24 hours means no: don't do it, don't spend, don't publish"].

## Steps
1. Use the Supabase connector to check Data Town:
   - pending_approvals where status='to confirm'
   - drafts where status='awaiting approval'
   - schedule_items where status='awaiting approval'
   - reply_approvals where status='awaiting approval'
2. Sort by due time and put them into one list:
```
For your approval today (N items):
1. [Ad] New product ad, [amount] per day × 7 days (Ads Specialist) — due 11/25 18:00 — link
2. [Post] 12/1 Instagram new product post (Instagram Writer) — planned for 12/1 12:00 — link
3. [Replies] 3 comment reply drafts (Inbox Manager) — link
Please reply like: "1 OK, 2 change…, 3 all OK"
```
3. After the boss replies, update each item's status in Data Town (agreed / not agreed / approved / sent back), and tell the responsible employee to go ahead or make changes.
4. Items still unanswered at the deadline: update them to "expired" following the rule above, and tell the responsible employee. Don't keep asking about the same item over and over.

## How to check
Every item on the list has an owner, a due time and a link; every decision by the boss is written back to Data Town.

## What to hand in
The approval list, and a record of status updates after the boss decides.
