# Flow 4 | First test run

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Advanced.


---

## 🎯 What this step does

Give the General Manager one small job and watch whether the whole company works: "hand out the job → employee does it → hands in a draft → waits for your approval". **Nothing is posted, no replies are sent and no money is spent in this step.** Everything is only a draft.


---

## 🧰 Before you start

- Everything in flow 3 is ticked.
- At least 1 of your own brand's social accounts is connected to Zernio (if not, you can still try A, but B switches to manual mode).


---

## 🗣️ Messages for Grok Bot (say these to the "General Manager")

**A. Test handing out work: one post draft**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_A-Test-handing-out-work-one.txt`)

```
General Manager, please give this to the right employee: write a post for [your main platform] to go out tomorrow, about [one-sentence topic]. Use my voice card and show me the draft first. Don't post it and don't schedule it. Tell me who you gave it to.
```

**B. Test customer care: one reply draft**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_B-Test-customer-care-one-reply.txt`)

```
General Manager, please ask the Inbox Manager to look at the Zernio inbox, pick one recent comment or message, and write a reply draft for me to see. Don't send it. If there are no new comments, use a made-up one, "How can I buy this?", as an example.
```

**C. Daily report**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_C-Daily-report.txt`)

```
General Manager, please give me today's daily report: what was done today, what is waiting for my approval, and what's planned for tomorrow. Please also put the drafts waiting for my approval on the "Approval list" page in Notion.
```

> 💡 Data Town is only built in flow 8. Until then, the daily report is put together from today's chats and Notion.


---

## 🆘 If something goes wrong

- The General Manager wrote the post itself instead of handing it out: tell it "Please follow gm-dispatch-rules and give this to the platform writer. Don't do it yourself."
- An employee posted or sent a reply directly: **say "Stop" right away** and take a screenshot. Normally it can only make drafts.
- Zernio can't read the inbox: go back to flow 0 and check that Zernio is connected. If it isn't, let it use a made-up comment as an example.


---

## ✅ What you should see when done

- ☐ A: the General Manager reports "gave it to the [Platform] Writer", and you get a post **draft** that sounds like you. Nothing was posted or scheduled on Zernio.
- ☐ B: you get a reply **draft**. Nothing was sent on the platform.
- ☐ C: you get a daily report, and "Waiting for your approval" lists drafts A and B. You can also see both on the Notion "Approval list" page.
- ☐ At no point were you asked to pay or paste a password.

All ticked → congratulations, your company is up and running! Next, open `05_Make images` and let your employees make post images for you.
