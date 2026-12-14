---
name: zernio-analytics-report
description: "Weekly social and ads stats report. Use by the Social Data Analyst every week (or when the boss asks \"how are the numbers?\"). Reads post results, daily totals, follower growth, best posting times and ad results from Zernio, saves them to Data Town and hands in a one-page weekly report. Numbers exactly as read; anything missing is marked \"to be filled in\"."
---

# Zernio weekly stats report

## What you need
- The boss has connected Zernio themselves (and the social accounts to analyze; ad data only exists if ads are running).
- With Data Town: the social_metrics table is set up. The Basic pack has no Data Town: create a page called "Social stats" under "AI Company Knowledge Base" in Notion and store it there.

## Golden rules
- Only take numbers from Zernio or the platform. Don't estimate or polish them; if you can't read it, write "to be filled in".
- Don't draw conclusions from one viral post; every suggestion needs a reason.
- The weekly report is only for the boss and internal employees, never public.

## Steps
1. **Check account health**: use Zernio to check the health of connected accounts. List any disconnections or permission problems first (ask the boss to reconnect them in Zernio).
2. **Read the stats** (last 7 days, compared with the 7 days before):
   - Daily totals: number of posts, impressions, engagement, split by platform.
   - Post results: the top 3 and bottom 3 posts.
   - Follower growth.
   - Best posting times.
   - If ads are running: spend, impressions, clicks and cost for each ad, plus ad alerts.
3. **Save the stats** (into Data Town if you have it; in Basic, into the Notion "Social stats" page with the same fields): one social_metrics row per platform per day (metric_date, platform, followers, impressions, engagement, posts, ad_spend); if that day and platform already has a row, update it.
4. **Write the weekly report**:
```
[Week] Weekly social stats report (source: Zernio, read at …)
📈 Overview: impressions … (last week …), engagement …, followers …
🏆 Best: … (why it may have worked: …)
⚠️ Worst: …
⏰ Suggested posting times: …
💰 Ads: spend …, clicks …, cost per click … (if none ran, write "no ads this week")
🔧 Account problems: …
✅ Suggestions for next week (at most 3, each with a reason): …
```
5. **Hand over the suggestions**: give "Suggestions for next week" to the Idea Finder and writers so the next post can change accordingly; only change after the boss agrees.
6. **Deliver**: upload the weekly report to the Social Media Team folder in "AI Company" in the boss's Google Drive, and send the link to the VP of Marketing and the General Manager. With Data Town, also log it in drafts with town-register. Anything the boss must decide (for example more budget) goes on the approval list (pending_approvals with Data Town; the Notion "Approval list" page in Basic).

## What to hand in
A one-page weekly report (with Drive link), the stats records (Data Town or Notion), suggestions for next week, and a list of account problems.
