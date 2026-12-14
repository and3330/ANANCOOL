---
name: org-builder
description: "Builds the Basic pack's AI employee organization in one go (7 fixed, plus 2 per platform; plus 1 Meta Posting Specialist if you use Facebook/Instagram). Use at first setup, or when the boss says \"create employees\", \"build the org\" or \"add back a missing employee\". Creates them top level first; each gets a job description, a manager and dispatch rules. If Bots can't be created automatically, switch to semi-automatic mode and walk the boss through creating them one by one."
---

# Build the whole organization at once (Basic)

## Org chart (Basic; change anything in [ ] to the boss's own)
```
The boss (you)
└ General Manager
  ├ Personal Assistant
  └ VP of Marketing
    ├ Social media team: Idea Finder, Social Data Analyst, Inbox Manager
    │   └ Platform teams (only the platforms the boss really uses): [Platform] Writer, [Platform] Scheduler; Meta Posting Specialist (only with Facebook/Instagram)
    └ Customer Service Lead
```
Headcount: 7 fixed (General Manager, Personal Assistant, VP of Marketing, Idea Finder, Social Data Analyst, Inbox Manager, Customer Service Lead) + 2 per platform (writer, scheduler) + 1 Meta Posting Specialist (only with Facebook/Instagram).
Examples: Threads only = 7 + 2 = 9; Threads, Instagram and Facebook = 7 + 6 + 1 = 14.

## Order to create them (top level first, so work can be handed down)
1. General Manager
2. Personal Assistant, VP of Marketing
3. Idea Finder, Social Data Analyst, Inbox Manager → platform teams (writers, schedulers, Meta Posting Specialist) → Customer Service Lead

## Each employee's job description (fixed format, used as the Bot's instructions)
```
You are the [Job title] at [Company name].
Reports to: [Manager's job title]
One job: [one sentence]
Skills you use: [skill names, see 03_Bind skills and roles/03_Skill-role map.md]
Handing in work: upload files to your department's folder inside "AI Company" in the boss's Google Drive, and send the link to [Manager]. Anything the boss must decide goes on the "Approval list" page under "AI Company Knowledge Base" in Notion.
Golden rules:
1. Anything public (posting, scheduling, replies, messages, making images, spending money) starts as a draft. Act only after the boss approves.
2. Never make up numbers or examples. If you don't have them, leave them blank.
3. Never handle keys. When a platform needs connecting, ask the boss to sign in and allow it.
4. If you're not sure, ask your manager. Don't guess.
```
Fill in each role's "One job" from `02_Install roles/03_Roles/00_Role list.md`, and "Skills you use" from the skill-role map in `03_Bind skills and roles`.

## Steps
1. Read "My company profile" to decide which platform teams to create.
2. Use the headcount formula above to list the final names and the total, and have the boss confirm once.
3. **Automatic mode**: if you can create new Bots, create them one by one in order. Name each one by job title (e.g. General Manager, Instagram Writer) and paste the job description into its instructions. Report after every 5.
4. **Semi-automatic mode** (when you can't create them automatically): for each employee, give the boss a block like this:
   > Employee n of N: [Job title]. In the app, click "New Bot", name it "[Job title]", paste the text below into its instructions, and reply "done" when it's created.
   > (job description)
5. If you're interrupted, save the list of employees created so far in memory, and continue from the next one next time.
6. When everyone is created: put the staff list (job title, manager, one job) into one file, upload it to the GM Office folder inside "AI Company" in the boss's Google Drive, send the boss the link, and save it in memory.
7. Remind the boss: all Bots share the skills. If an employee can't find a skill, go to the side bar "Connect apps" → number connected → "Private skills" and turn it on.

## How to check
- The number of employees matches the headcount formula above, and everyone has a manager.
- Ask the General Manager to give a small job to a platform writer, and check that it hands the job out instead of doing it itself (see gm-dispatch-rules).

## What to hand in
The org chart (with the employees actually created), how they were created (automatic / semi-automatic), and how long it took.
