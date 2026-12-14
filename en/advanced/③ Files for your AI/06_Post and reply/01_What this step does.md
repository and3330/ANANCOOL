# Flow 6 | Posting and replying

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Advanced.


---

## 🎯 What this step does

Your AI employees use **Zernio** to run Facebook, Instagram, Threads, X and other platforms for you:

- **Posting**: the writer drafts → you check → the scheduler schedules or publishes → the post is logged.
- **Replying**: the Inbox Manager reads comments and messages → drafts replies → they're sent only after you say "OK".


---

## ⭐ Social media team: who does what

- **Idea Finder**: finds fresh topics on X and related websites, and gives you a topic list to choose from.
- **[Platform] Writer**: plans the topic you picked and writes the post for that platform.
- **[Platform] Scheduler**: takes the posts you approved and schedules or publishes them to each platform with Zernio.
- **Social Data Analyst**: reads the stats Zernio sends back (reach, engagement, comments), finds out which kinds of posts work, and suggests changes so the next post does better.
- **Inbox Manager**: uses Zernio to read comments and messages and handle customer replies, but always **drafts first**. Nothing is sent until you confirm.


---

## 🧩 Skills and roles used

- 🟦 **Find fresh topics on X and websites, come up with ideas**
  - Role: Idea Finder
  - Skill: social-knowledge-carousel
- 🟦 **Images**
  - Role: Idea Finder, [Platform] Writer
  - Skill: atlas-post-image (uses the image from flow 5)
- 🟦 **Write post drafts**
  - Role: [Platform] Writer
  - Skill: marketing-copy-style, social-writer-workflow; Threads also uses threads-controversy-writer
- 🟦 **Approval list (Notion "Approval list" page)**
  - Role: General Manager, Personal Assistant
  - Skill: approval-queue
- 🟦 **Schedule / publish**
  - Role: [Platform] Scheduler, Meta Posting Specialist
  - Skill: zernio-social-scheduling
- 🟦 **Log posts**
  - Role: [Platform] Scheduler
  - Skill: post-registration
- 🟦 **Read Zernio stats, suggest changes**
  - Role: Social Data Analyst
  - Skill: zernio-analytics-report
- 🟦 **Read comments and messages, draft replies**
  - Role: Inbox Manager, Customer Service Lead
  - Skill: zernio-inbox-care
- 🟦 **Auto-message people who comment a keyword (turned on only after approval)**
  - Role: Inbox Manager
  - Skill: comment-keyword-funnel


---

## 🧰 Before you start

- Everything in flow 5 is ticked: you have at least 1 post image you chose, labeled "for posting".
- Notion has an "Approval list" page under "AI Company Knowledge Base" (you made it in flow 0).
- The platforms you want to post on are connected to Zernio (each social account uses 1 Zernio slot; the first 2 are free, accounts 3–10 are US$6 each per month).
- Using X through Zernio is charged by X's official usage from your prepaid balance. If you don't want to spend money, don't connect X yet.


---

## ⭐ A. Posting (say these to the "General Manager")

**A0 The Idea Finder looks for fresh topics**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_A0-The-Idea-Finder-looks-for.txt`)

```
General Manager, please have the Idea Finder use X and related websites to find fresh topics from the last 7 days about [my industry / product]. Put together a list of 5: the topic, why now is a good time to post it, and the source link. Don't write posts and don't publish anything. Let me choose first.
```

**A1 Write drafts**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_A1-Write-drafts.txt`)

```
General Manager, please have the [Platform] Writer write a [Facebook / Instagram / Threads / X] post about [one-sentence topic]. Use my voice card and copy style card, and give me 2 draft versions. Use the image I chose in flow 5. Don't schedule or publish yet. Put the drafts on the approval list.
```

**A2 You check and edit**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_A2-You-check-and-edit.txt`)

```
I choose version [1 / 2]. Please change [what to change], then show me again.
```

**A3 After approval, schedule (or publish)**

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_A3-After-approval-schedule.txt`)

```
OK, this one is approved. Please have the Scheduler use Zernio to schedule it for [date time] on [platform]. When it's scheduled, report back the content, time and platform as shown in Zernio, and log the post with post-registration.
```

> 💡 Want to post right now? Change "schedule it for [date time]" to "publish it now".


### ✅ What you should see when done (posting)

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ You got 2 draft versions that sound like you. Before you said "OK", Zernio only had drafts, nothing scheduled or published.
- ☐ After approval, the post shows up in Zernio's schedule list with the right time and platform.
- ☐ The Notion post log has one new entry.
- ☐ When the scheduled time comes, the post really appears on the platform.


---

## ⭐ B. Replying (say these to the "General Manager")

**B1 Read comments and messages**

📋 **Copy all of this (part 5)** (also saved as `02_Prompts/05_B1-Read-comments-and-messages.txt`)

```
General Manager, please have the Inbox Manager use Zernio to read the comments and messages from the last 24 hours on [platform], and list them: who, what they said, whether to reply, and how urgent it is. Don't reply to any of them yet.
```

**B2 Draft replies (draft first, sent only after I confirm)**

📋 **Copy all of this (part 6)** (also saved as `02_Prompts/06_B2-Draft-replies.txt`)

```
Please have the Inbox Manager draft a reply for each item on the list that needs one, in my voice. Don't send any of them yet. For refunds, complaints, prices and similar, mark them "I'll look at this myself". Put the drafts on the approval list.
```

**B3 Sent only after you say "OK"**

📋 **Copy all of this (part 7)** (also saved as `02_Prompts/07_B3-Sent-only-after-you-say.txt`)

```
Numbers [1, 3] can be sent. Change number [2] to [your changes] and show me again. After sending, report the status of each one.
```

**B4 (optional) Auto-message people who comment a keyword**

📋 **Copy all of this (part 8)** (also saved as `02_Prompts/08_B4-Auto-message-people-who-comment-a.txt`)

```
Please have the Inbox Manager use comment-keyword-funnel to design a rule: when someone comments "[keyword]" on [post], automatically send them a message with [content]. Give me the rule as a draft first. Turn it on only after I approve.
```


### ✅ What you should see when done (replying)

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ You got a list of comments and messages, and no replies have been sent on the platform yet.
- ☐ Every item that needs a reply has a draft. Sensitive questions are marked "I'll look at this myself".
- ☐ Only the ones you said "OK" to were sent, and you can see the replies on the platform.
- ☐ The auto-message rule stays off until you approve it.


---

## ⭐ C. Check the stats and improve your posts (say these to the "General Manager")

**C1 Read the stats**

📋 **Copy all of this (part 9)** (also saved as `02_Prompts/09_C1-Read-the-stats.txt`)

```
General Manager, please have the Social Data Analyst use Zernio to read the post stats for the last 7 days on [platform] (reach, engagement, comments, clicks), and use zernio-analytics-report to write a report: the 3 best posts, the 3 worst posts, and possible reasons. Only use the numbers Zernio shows. Don't estimate.
```

**C2 Suggest changes**

📋 **Copy all of this (part 10)** (also saved as `02_Prompts/10_C2-Suggest-changes.txt`)

```
Based on this report, please have the Social Data Analyst suggest 3 changes for next week's posts (topics, posting times, how to open the post, images), for the writers and the Idea Finder. Show me first. Only make changes after I agree.
```


### ✅ What you should see when done (stats)

- ☐ You got a stats report, and the numbers match what Zernio shows.
- ☐ You got 3 suggestions. After you agreed, the writer's next post follows them.


---

## 🆘 If something goes wrong

- An employee posted or sent a reply directly: **say "Stop" right away** and take a screenshot. Normally it can only make drafts.
- Zernio can't read a platform: go back to `00_Read me/03_Platform sign-up list.md` and check that the platform is connected to Zernio.
- Platforms not connected to Zernio: the employee switches to "manual mode". It gives you a draft and you paste it on the platform yourself.

All ticked → open `07_Find customers` and let your employees start finding customers for you.
