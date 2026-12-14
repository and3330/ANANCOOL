# Flow 1 | Install skills (17 in Basic)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Basic.


---

## 🎯 What this step does

It saves 17 "employee skills" into your Grok Bot. A skill is an employee's work instructions (SOP). You install them in 3 batches. **Send one batch at a time**, check it, then send the next.


---

## 📁 What's in this folder

```
01_Install skills/
├ 01_What this step does.md (this file)
├ 02_Prompts/
├ 03_Skills/
│  ├ Batch 1_Company rules/  7 skills: org-builder, gm-dispatch-rules, request-ticket-routing, deliverable-handoff, kb-lookup-writeback, approval-queue, daily-report
│  ├ Batch 2_Social media/  9 skills: marketing-copy-style, social-writer-workflow, social-knowledge-carousel, threads-controversy-writer, comment-keyword-funnel, post-registration, zernio-social-scheduling, zernio-inbox-care, zernio-analytics-report
│  └ Batch 3_Images/  1 skill: atlas-post-image
└ 04_Checklist.md
```

> 💡 Which employee gets each skill: see `03_Bind skills and roles/03_Skill-role map.md`.


---

## 🧰 Before you start

- Everything in flow 0 is ticked.
- Open a **new chat** just for installing skills.


---

## 🗣️ Messages for Grok Bot

**① First message (say it once)**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_First-message.txt`)

```
I bought the "Grok Bot Employee Pack (Basic)". I'm going to send you skill folders in 3 batches. For each batch, do this: save the SKILL.md in each folder as one of your skills (use the name and description at the top of the file, and keep the body exactly as written; if there is a references folder, add those files to the end of the body, each with a line "## Appendix: file name" in front). Before saving, check whether my skill library already has a skill with the same name. If it does, ask me whether to overwrite, rename (add -pack to the end) or skip. After each batch, list the names and number of skills you saved. Don't create employees, don't connect platforms, don't spend money. Only save skills. When you're ready, reply "OK".
```

**② Drag the "03_Skills/Batch 1_Company rules" folder (or its zip) into the chat box and paste**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Batch-1.txt`)

```
This is batch 1. Please save these as skills, then list the names and the number saved.
```

**③ When batch 1 looks right, send "03_Skills/Batch 2_Social media" and then "03_Skills/Batch 3_Images". Each time, paste**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Batches-2-and-3.txt`)

```
This is batch N. Please save these as skills, then list the names and the number saved.
```

**④ When all batches are in, paste**

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_Check-all-17.txt`)

```
Please list every skill you have saved from the "Grok Bot Employee Pack (Basic)" and the total number. Compare it with the list of 17 and tell me straight away if any are missing.
```


---

## 🆘 If something goes wrong

- Can't drag it in / can't unzip it: tell it "I'll give you the folders one at a time", and send one skill folder at a time.
- A skill won't save: take a screenshot, send it and say "This skill failed to save. Please find out why." If it still fails, skip it, write down the name and deal with it at the end.
- Same name already exists: choose "rename (add -pack)" so you don't overwrite your own skill.


---

## ✅ What you should see when done

- ☐ For every batch, Grok Bot replied with "the names and number of skills saved": batch 1 = 7, batch 2 = 9, batch 3 = 1.
- ☐ The final total is **17**, and the names match the map. Anything missing is written down.
- ☐ You can see these skills in the app's skill settings.
- ☐ Grok Bot did not create employees by itself, and did not ask you to connect platforms or pay.

All ticked → open `02_Install roles`.
