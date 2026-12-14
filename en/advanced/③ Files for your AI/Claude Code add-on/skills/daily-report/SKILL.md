---
name: daily-report
description: "Daily / weekly report. Use by the General Manager at a set time each day (or when the boss asks \"how did today go?\" or \"what got done this week?\"). Gathers work handed out, results, approvals, schedules, customer care and stats from Data Town, and gives the boss one page."
---

# Daily / weekly report

## When
- Daily: every day at [change this to your time, e.g. 18:00].
- Weekly: every [change this, e.g. Monday 09:00], plus a summary of the data analyst's weekly report.
- If the boss wants an automatic report at a set time, they can say "Give me a daily report every day at 18:00" and set it as a schedule (read-only, sent only to the boss, nothing public).

## Steps
1. Use the Supabase connector to check today's (or this week's) data in Data Town:
   - agent_activity: what work was handed out, how many finished
   - drafts: how many new results, how many in each status
   - pending_approvals: how many are waiting for the boss, and which one is due soonest
   - schedule_items: posts going out tomorrow
   - reply_approvals: how many inbox replies are waiting for approval
   - social_metrics: key numbers for the last day (the full set only in the weekly report)
2. Write it as one page:
```
[Date] Daily report
✅ Done today: N items (list the 3 most important, with links)
⏳ Waiting for you: N items (most urgent: …, due …)
📅 Going out tomorrow: …
💬 Inbox: N replies awaiting approval, N complaints
📈 Stats: … (if there's no data, write "no data yet")
❓ Needs your decision: …
```
3. Give it to the boss, and log it in drafts with town-register (type "daily report").

## Golden rules
- Only take numbers from Data Town or the platform. Don't estimate or polish them; if there's none, write "no data yet".
- The daily report only goes to the boss, never to a group chat or anyone outside.

## What to hand in
One page of daily / weekly report.
