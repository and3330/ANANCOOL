# Flow 11 | Collect ad data automatically → write an ad strategy

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).


---

## 🎯 What this step does

Before you run ads, look at how others in the market run theirs:

1. **Collect data**: an Apify scraper (an "Actor") automatically collects the ads that your industry and your competitors are running in the Meta Ad Library.
2. **Make a strategy**: the data goes to the "Product Marketing Analysis Manager", who turns it into an **ad strategy**.
3. **Back to you**: you confirm the strategy, and flow 12 runs ads following it.


---

## 🧩 Roles and skills used

- 🟦 **Collect ad data (Apify)**
  - Role: Product Marketing Analysis Manager
  - Skill: The 44 skills don't include a dedicated "ad data collection" skill yet; it can follow the Apify sweep method in threads-controversy-writer
- 🟦 **Study competitors, make the ad strategy**
  - Role: Product Marketing Analysis Manager
  - Skill: There is no dedicated "ad strategy" skill yet; it can follow market-development (business development) and zernio-analytics-report (report format)
- 🟦 **Review the strategy**
  - Role: VP of Marketing, General Manager
  - Skill: approval-queue
- 🟦 **Run ads following the strategy**
  - Role: Ads Specialist
  - Skill: zernio-ads-launch (flow 12)

> 💡 The "Product Marketing Analysis Manager" is a new role; see `02_Install roles/03_Roles/00_Role list.md`. If you haven't created this role yet, go back to flows 2 and 3 to create it and bind its skills.


---

## 🧰 Before you start

- Flow 10 is ticked (or at least flow 9); Data Town from flow 8 is built.
- You have signed up for **Apify** (https://apify.com) and connected it in Grok Bot. The Free plan includes US$5 of usage a month, no credit card needed; when it's used up, it stops for that month.
- Before running anything, have the employee find out which Actor to use and what one run costs. The Apify Store has Actors such as "Facebook Ads Library Scraper" that collect from the Meta Ad Library. Each Actor has its own pricing, so **always ask the employee for a quote before running it**.
- Only collect **public** ad information. No collecting personal data, no messaging strangers.


---

## ⭐ 11-1 Create the "Product Marketing Analysis Manager" (only if you haven't yet)

**Paste to Grok Bot:**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_Paste-to-Grok-Bot.txt`)

```
Please add one employee from the role list, the "Product Marketing Analysis Manager", reporting to the VP of Marketing. One job: collect public ad data and competitor information, and write an ad strategy for me and the Ads Specialist. For now, bind the skills for everyone plus market-development and zernio-analytics-report, and leave its own skills empty. When it's created, show me its instructions.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (tables: ad_research / drafts).
- ☐ The app has a new "Product Marketing Analysis Manager" who reports to the VP of Marketing, with its one job and the golden rules in its instructions.


---

## ⭐ 11-2 Collect ad data automatically with Apify

**① Quote first (don't run it yet)**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Quote-first.txt`)

```
Product Marketing Analysis Manager, I want to make an ad strategy. My product is [product / service], my competitors are [competitor 1, competitor 2, competitor 3] (if I don't know, find 3 for me), and my market is [country / area]. Please use Apify to find an Actor that can collect from the Meta Ad Library and competitors' ads, and tell me: which Actor, which fields it will collect, how many results, roughly what it costs, and whether it goes over my free allowance. Don't run it yet.
```

**② After approval, a small test run**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_After-approval-a-small-test-run.txt`)

```
OK, do a small test run first: at most 20 currently running ads per competitor. When done, report the actual cost, and put the results into a table: competitor, main points of the ad copy, image / video type, call-to-action button, start date, platforms, and the landing page it links to.
```

**③ (optional) Also collect traffic data**

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_Also-collect-traffic-data.txt`)

```
Also use Apify to look at these competitors' public data: Page followers, recent post engagement, and what type of landing page they use. Again, quote first and only run after I say OK.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (tables: ad_research / drafts).
- ☐ Before running, you got the Actor name, fields, number of results and estimated cost, and it only ran after you approved.
- ☐ You got a competitor ad table with real collected ads for each competitor; the actual cost was reported and didn't go over your allowance.
- ☐ The table has no personal data, only public ad content.


---

## ⭐ 11-3 Write the ad strategy

**Paste to the "Product Marketing Analysis Manager":**

📋 **Copy all of this (part 5)** (also saved as `02_Prompts/05_Paste-to-Product-Marketing-Analysis-Manager.txt`)

```
Based on the ad data you just collected, please write an ad strategy for me. Include: 1. what message each competitor pushes and what kind of creative they use (image / video / carousel), and which ads have run the longest (usually a sign they work); 2. the 3 messages you suggest my product should lead with; 3. the suggested audience (area, age, interests); 4. the suggested ad goal (messages / clicks / reach); 5. the suggested daily budget and number of test days (give a range, mark it as a suggestion; I make the final decision); 6. directions for 3 ad images and 3 versions of ad copy. Wherever there is no data behind it, mark it "no data behind this". Don't make up results. When done, give it to me, with a copy to the Ads Specialist.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (tables: ad_research / drafts).
- ☐ You got a strategy with all 6 parts, and every suggestion can say which competitor ads it is based on.
- ☐ The budget is only a suggested range, and no money started being spent automatically.
- ☐ Everything without data behind it is marked "no data behind this".


---

## ⭐ 11-4 Confirm the strategy and hand it to flow 12

**Paste to Grok Bot:**

📋 **Copy all of this (part 6)** (also saved as `02_Prompts/06_Paste-to-Grok-Bot.txt`)

```
I've checked this ad strategy. Change [what to change], then finalize it. Please save it in the main knowledge base with the title "Ad strategy (date)", and give it to the Ads Specialist. In flow 12, ads will run following this strategy.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (tables: ad_research / drafts).
- ☐ Notion (or your main knowledge base) has a finalized "Ad strategy" page.
- ☐ Ask the Ads Specialist "What ad strategy do you have?" and it can tell you the main messages, the audience and the budget range.

All ticked → open `12_Run ads`.


---

## 🆘 If something goes wrong

- The Apify free allowance is used up: the Free plan stops for that month. Wait for next month, or decide for yourself whether to upgrade (the employee always asks you before upgrading).
- No ads found for a competitor: that competitor may not be running ads right now. Try another competitor, or search by keyword instead.
- An Actor run fails: have the employee read out the error message. Before switching to another Actor, it gives you a quote again.
