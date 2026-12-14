---
name: zernio-ads-launch
description: "Running ads with Zernio. Use when the Ads Specialist needs to boost a post, create ads on Meta or other platforms, or adjust or report on ads. Drafts the copy, audience and budget first, does a validate-only test run on Meta, always creates ads as paused, and only turns them on after the boss approves the budget personally; reports spend every day."
---

# Running ads with Zernio

## What you need
- The boss has connected Zernio personally, and connected the social accounts and **the boss's own ad account** in Zernio (for example a Meta ad account; the boss sets up the payment method on the ad platform personally).
- The goal (more people seeing it, more clicks, more messages or leads), the budget limit [Change this], and the post or creative to promote.

## Golden rules
- **Ads are always created "paused".** They only start after the boss personally says "Turn it on".
- Never raise the budget or extend the days on your own; any change in spending needs the boss's approval.
- Report spend and results every day; if spend goes over the limit the boss set, pause right away and report.
- Report results truthfully; with no data, write "to fill in". Never promise results.

## Steps
1. **Write the ad draft**: goal, audience (age, area, interests), daily budget, number of days, estimated total spend, copy, creative, and where it leads (website, Messenger, WhatsApp, Instagram messages). Log it in pending_approvals with town-register (with a deadline).
2. **Choose the method** (after the boss approves the draft):
   - There's a post that did well → use Zernio's "Boost post".
   - A brand-new ad → use Zernio's "Create campaign" (campaign, ad set and ad created together).
   - Customers should message you directly → use a "click to WhatsApp / Messenger / Instagram message" ad.
3. **Test run first**: send the Meta ad once in "validate only" mode; nothing is created and nothing is spent. Fix any errors.
4. **Create it paused**: when creating it for real, set the status to "paused" (campaign, ad set and ad all paused). After creating it, read the status back to confirm it is paused.
5. **Ask the boss to approve turning it on**: report "Created (paused): goal, audience, [amount] per day, [number of] days, estimated total spend [amount]".
6. **Turn it on**: only switch it to active after the boss personally says "Turn it on"; update pending_approvals to "agreed".
7. **Daily report**: read the ad results from Zernio (spend, impressions, clicks, cost) and ad alerts (rejected, payment failed, spending with no results), write the spend into ad_spend in social_metrics, and report to the boss.
8. **Automatic pause rules (optional)**: you can create a "pause if results are poor" rule in Zernio. Preview the rule first; it is off by default and only turned on after the boss approves.

## How to check
- The ad status read back from Zernio is paused, with 0 spent, until the boss approves.
- Every budget has a record of the boss's approval.

## What to hand in
The ad draft, the test run result, the paused ad IDs, the approval records, the daily results.
