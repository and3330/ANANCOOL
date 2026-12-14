# Flow 8 | Build your Data Town (database + dashboard)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).


---

## 🎯 What this step does

Data Town is your company's "main database + dashboard". Once it is built, everything your employees make in flows 9 to 12 (drafts, posts, comment replies, videos, ads, ad data) is logged here automatically. Open the dashboard and you know what your company did today and what is waiting for your approval.

1. Use **your own Supabase** to build the database and its tables.
2. Use **your own Vercel** to put a dashboard website online.
3. From then on, Grok Bot logs the output of every step automatically.


---

## 🧩 Skills and roles used

- 🟦 **Build the database, put the dashboard online**
  - Role: General Manager
  - Skill: social-town-setup
- 🟦 **Log every piece of output**
  - Role: Everyone
  - Skill: town-register
- 🟦 **Approval list**
  - Role: General Manager, Personal Assistant
  - Skill: approval-queue
- 🟦 **Daily report (reads from Data Town)**
  - Role: General Manager
  - Skill: daily-report


---

## ⭐ Table plan

- 🟦 **Drafts**
  - Table: drafts
  - What's in it: Title, link, author and status of each finished piece
- 🟦 **Posts**
  - Table: schedule_items
  - What's in it: Scheduled / published posts
- 🟦 **Comments**
  - Table: reply_approvals
  - What's in it: Reply drafts for comments and messages, and whether they were sent
- 🟦 **Product pages**
  - Table: drafts (type: product page)
  - What's in it: Links to the 6 square (1:1) images and the full product page
- 🟦 **Videos**
  - Table: videos
  - What's in it: Video script, voice-over, link to the final video, status
- 🟦 **Ads**
  - Table: ads
  - What's in it: Ad campaigns, status (paused / active), budget, spend
- 🟦 **Ad data**
  - Table: ad_research
  - What's in it: Competitor ads collected with Apify, and the ad strategy
- 🟦 **Others (built into the skill)**
  - Table: staff, pending_approvals, todos, agent_activity, social_metrics, town_owners
  - What's in it: Staff list, waiting for approval, to-dos, work log, social stats, dashboard login list


---

## 🧰 Before you start

- Everything in flow 7 is ticked.
- The items waiting for approval from flows 4–7 are on the Notion "Approval list" page for now. Once Data Town is built, you can ask Grok Bot to move the unfinished items into Data Town.
- Supabase and Vercel are both signed up and connected in Grok Bot (see `00_Read me/03_Platform sign-up list.md`).
- Free plan reminder: Supabase Free allows up to 2 active projects, and a project may be paused after a week with no activity (it can be restored); Vercel Hobby is for personal or non-commercial use only.
- 🔒 **Keys only go on the official sign-in card or in the masked input box that Grok Bot pops up.** Never paste them into the chat. The dashboard web page may only contain the "public" key (anon / publishable key). The admin key (service role / secret) never goes into a web page, a file or the chat.


---

## ⭐ 8-1 Build the database (Supabase)

**Paste to Grok Bot (say it to the General Manager):**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_Paste-to-Grok-Bot.txt`)

```
General Manager, please use social-town-setup to build my Data Town. First use the Supabase connector to list my organizations and projects, and tell me you are going to create a project called "[my brand]-town". Create it only after I agree. When it's created, run the schema.sql in the skill's appendix, and add three more tables: videos, ads and ad_research. Turn on RLS for every table. When done, list all the tables for me and run a security check. If you need a key, only ask me to type it in the masked input box.
```


### ✅ What you should see when done

- ☐ Your Supabase has a new "[your brand]-town" project.
- ☐ The tables Grok Bot lists include: drafts, schedule_items, reply_approvals, videos, ads, ad_research, plus staff, pending_approvals, todos, agent_activity, social_metrics, town_owners.
- ☐ RLS is on for every table, and the security check has no red warnings.


---

## ⭐ 8-2 Put the dashboard online (Vercel)

**Paste to Grok Bot:**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Paste-to-Grok-Bot.txt`)

```
Please follow social-town-setup to put the dashboard on my Vercel, with the project name "[my brand]-town". The dashboard must show seven sections: waiting for approval today, drafts, post schedule, comment replies, videos, ads and ad data. The web page may only contain the public anon key. When it's online, send me the dashboard link, and add the dashboard link to Supabase's login redirect settings. Login uses my email [your email].
```


### ✅ What you should see when done

- ☐ You got a dashboard link (your own Vercel link).
- ☐ Without logging in, you can't see any data. After you log in with the email sent to your address, you can see the dashboard.
- ☐ The dashboard has sections for waiting for approval, drafts, posts, comments, videos, ads and ad data.


---

## ⭐ 8-3 Set up automatic logging

**Paste to Grok Bot:**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Paste-to-Grok-Bot.txt`)

```
From now on, every employee logs each finished piece of output in Data Town with town-register: drafts go in drafts, schedules in schedule_items, reply drafts in reply_approvals, videos in videos, ads in ads, ad data and strategy in ad_research; anything I need to decide goes in pending_approvals. Only log links and summaries, never keys or personal data. Please add this rule to every employee's instructions, and report the names when done.
```

**Test one item:**

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_Test-one-item.txt`)

```
Please use town-register to log one test draft titled "Test, OK to delete", then tell me where to find it on the dashboard. After I see it, delete it.
```


### ✅ What you should see when done

- ☐ Every employee's instructions include the rule "log it with town-register when done".
- ☐ The item "Test, OK to delete" appeared on the dashboard, and was deleted after you checked it.
- ☐ You can ask Grok Bot to add the post draft and reply draft from the flow 4 test run, and see them on the dashboard.

All ticked → open `09_Make videos`. From now on, in flows 9 to 12, every "What you should see when done" has one more item: **you can see this item in Data Town**.


---

## 🆘 If something goes wrong

- Can't read Supabase / Vercel: go back to the platform sign-up list and say "Connect my Supabase" or "Connect my Vercel" again to sign in once more.
- Grok Bot can't create the project or put it online directly: follow its instructions and click through on the Supabase / Vercel website yourself, then tell it when done.
- The dashboard was paused after a week with no use: go to the Supabase website and click Resume.
- You see any admin key in a web page or in the chat: ask Grok Bot to stop right away, and create a new key in Supabase.
