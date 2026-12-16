# Flow 1 | Install skills

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).


---

## 🎯 What this step does

It saves 44 "employee skills" into your Grok Bot. A skill is an employee's work instructions (SOP). You install them in 5 batches. **Send one batch at a time**, check it, then send the next.


---

## 📁 What's in this folder

```
01_Install skills/
├ 01_What this step does.md (this file)
├ 02_Prompts/
├ Skill URL list.md (for Method A: each skill's URL on GitHub)
├ 03_Skills/
│  ├ Batch 1_Company rules/  13 skills: grokbot-onboarding, org-builder, connection-checklist, social-town-setup, town-register, gm-dispatch-rules, request-ticket-routing, chat-request-intake, deliverable-handoff, kb-lookup-writeback, company-okr, approval-queue, daily-report
│  ├ Batch 2_Admin and social/  11 skills: finance-admin-basic, marketing-copy-style, social-writer-workflow, social-knowledge-carousel, threads-controversy-writer, comment-keyword-funnel, post-registration, zernio-social-scheduling, zernio-inbox-care, zernio-analytics-report, zernio-ads-launch
│  ├ Batch 3_Market and planning/  5 skills: market-development, sales-script, academic-columnist, short-video-script, short-video-editing-workflow
│  ├ Batch 4_Video and design/  11 skills: shot-script-director, prompt-master-text-to-video, prompt-master-image-to-video, prompt-master-video-continuity, prompt-master-short-video, ai-short-drama-director, screenwriter-architect, script-doctor-architect, character-bible-generator, product-visual-architect, ecommerce-detail-page-six-images
│  └ Batch 5_Images and finding customers/  4 skills: lead-finder, outreach-email-draft, follow-up-sequence, atlas-post-image
└ 04_Checklist.md
```

> 💡 What is in each batch: see the "Batch" column in `03_Bind skills and roles/03_Skill-role map.md`.


---

## 🧰 Before you start

- Everything in flow 0 is ticked.
- Open a **new chat** just for installing skills.


---

## 🗣️ Messages for Grok Bot

Pick one of two methods:
- **Method A: let Grok Bot read from GitHub (no download needed).** Use this if all you have is the GitHub link.
- **Method B: drag the folders into the chat.** Use this if the pack's files are already on your computer (for example, you got the zip).

### Method A: let Grok Bot read from GitHub

**① First message (say it once)**

📋 **Copy all of this (Method A, part 1)** (also saved as `02_Prompts/05_MethodA-First-message.txt`)

```
I bought the "Grok Bot Employee Pack (Advanced)". Please go to GitHub and save the skills in 5 batches. The skill URL list is here: https://raw.githubusercontent.com/and3330/ANANCOOL/main/en/advanced/%E2%91%A2%20Files%20for%20your%20AI/01_Install%20skills/Skill%20URL%20list.md  For each batch, do this: read the URLs for every skill in that batch from the list, and save each SKILL.md as one of your skills (use the name and description at the top of the file, and keep the body exactly as written: don't rewrite or summarize; if a skill has attachment URLs, add them to the end of the body in order, each with a line "## Appendix: file name" in front). Before saving, check whether my skill library already has a skill with the same name. If it does, ask me whether to overwrite, rename (add -pack to the end) or skip. If a URL can't be read, list it for me. Don't guess what it says. After each batch, list the names and number of skills you saved. Don't create employees, don't connect platforms, don't spend money. Only save skills. When you're ready, reply "OK".
```

**② Batch 1: paste**

📋 **Copy all of this (Method A, part 2)** (also saved as `02_Prompts/06_MethodA-Batch-1.txt`)

```
Please read batch 1 from the list and save it as skills, then list the names and the number saved, and any URLs you couldn't read.
```

**③ When batch 1 looks right, do batches 2, 3, 4 and 5 in order. Each time, paste (change N to the batch number)**

📋 **Copy all of this (Method A, part 3)** (also saved as `02_Prompts/07_MethodA-Batches-2-to-5.txt`)

```
Please read batch N from the list and save it as skills, then list the names and the number saved, and any URLs you couldn't read.
```

**④ When all batches are done, paste part 4 from Method B below ("Check all 44").**

### Method B: drag the folders into the chat

**① First message (say it once)**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_First-message.txt`)

```
I bought the "Grok Bot Employee Pack (Advanced)". I'm going to send you skill folders in 5 batches. For each batch, do this: save the SKILL.md in each folder as one of your skills (use the name and description at the top of the file, and keep the body exactly as written; if there is a references folder, add those files to the end of the body, each with a line "## Appendix: file name" in front). Before saving, check whether my skill library already has a skill with the same name. If it does, ask me whether to overwrite, rename (add -pack to the end) or skip. After each batch, list the names and number of skills you saved. Don't create employees, don't connect platforms, don't spend money. Only save skills. When you're ready, reply "OK".
```

**② Drag the "03_Skills/Batch 1_Company rules" folder (or its zip) into the chat box and paste**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Batch-1.txt`)

```
This is batch 1. Please save these as skills, then list the names and the number saved.
```

**③ When batch 1 looks right, send batches 2, 3, 4 and 5 in order. Each time, paste**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Batches-2-to-5.txt`)

```
This is batch N. Please save these as skills, then list the names and the number saved.
```

**④ When all batches are in, paste**

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_Check-all-44.txt`)

```
Please list every skill you have saved from the "Grok Bot Employee Pack (Advanced)" and the total number. Compare it with the list of 44 and tell me straight away if any are missing.
```


---

## 🆘 If something goes wrong

- Method A can't read a URL: ask it to "read the URLs you couldn't read again". If that still fails, drag those skills in with Method B, or write down the names and deal with them at the end.
- Can't drag it in / can't unzip it: tell it "I'll give you the folders one at a time", and send one skill folder at a time.
- A skill won't save: take a screenshot, send it and say "This skill failed to save. Please find out why." If it still fails, skip it, write down the name and deal with it at the end.
- Same name already exists: choose "rename (add -pack)" so you don't overwrite your own skill.


---

## ✅ What you should see when done

- ☐ For every batch, Grok Bot replied with "the names and number of skills saved": batch 1 = 13, batch 2 = 11, batch 3 = 5, batch 4 = 11, batch 5 = 4.
- ☐ The final total is **44**, and the names match the map. Anything missing is written down.
- ☐ You can see these skills in the app's sidebar under "Connect apps" → "Private skills".
- ☐ Grok Bot did not create employees by itself, and did not ask you to connect platforms or pay.
- ☐ If you used Method A: every URL it couldn't read has been read again, or written down.

All ticked → open `02_Install roles`.
