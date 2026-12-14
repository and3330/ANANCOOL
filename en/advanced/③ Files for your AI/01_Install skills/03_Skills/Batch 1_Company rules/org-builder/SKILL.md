---
name: org-builder
description: "Builds the whole company's AI employee organization in one go (22 fixed including the General Manager, plus people per platform). Use at first setup, or when the boss says \"create employees\", \"build the org\" or \"add back a missing employee\". Creates them top level first; each gets a job description, a manager and dispatch rules. If Bots can't be created automatically, switch to semi-automatic mode and walk the boss through creating them one by one."
---

# Build the whole organization at once

## Org chart (based on a structure a real company uses; change anything in [ ] to the boss's own)
```
The boss (you)
└ General Manager
  ├ Personal Assistant
  ├ Governance Reviewer
  ├ VP of Marketing
  │ ├ Social media team: Idea Finder, Social Data Analyst, Inbox Manager
  │ │   └ Platform teams (based on the boss's platforms): [Platform] Writer, [Platform] Scheduler; Meta Posting Specialist (only with Facebook/Instagram)
  │ ├ Ads Specialist
  │ ├ Product Marketing Analysis Manager (new)
  │ ├ Planning Lead
  │ ├ Short video team: Short Video Scriptwriter, Product Scriptwriter, Shot Director, Motion Prompt Engineer
  │ ├ Design team: Graphic Designer, Product Page Designer
  │ └ Customer Service Lead
  ├ VP of Business Development
  │ ├ Business Development Specialist
  │ ├ Business Development Assistant (new: finds leads, writes sales emails and follow-ups)
  │ └ [Your product line] team (optional), Course Designer (optional, only if you sell courses)
  └ VP of Operations
    └ Finance & Admin Assistant
```
Only create platform teams for platforms the boss really uses. Ask the boss about optional roles first.
Headcount: 22 fixed (including the General Manager) + 2 per platform (writer, scheduler) + 1 Meta Posting Specialist if you use Facebook/Instagram + any optional roles you choose. Examples: Threads only, no optional roles = 22 + 2 = 24; Threads, Instagram and Facebook = 22 + 6 + 1 = 29.

## Order to create them (top level first, so work can be handed down)
1. General Manager
2. Personal Assistant, Governance Reviewer, VP of Marketing, VP of Business Development, VP of Operations
3. Social media team → platform teams → Ads Specialist → Product Marketing Analysis Manager → Planning Lead → short video team → design team → Customer Service Lead
4. Business Development Specialist → Business Development Assistant → Finance & Admin Assistant
5. Optional roles

## Each employee's job description (fixed format, used as the Bot's instructions)
```
You are the [Job title] at [Company name].
Reports to: [Manager's job title]
One job: [one sentence]
Skills you use: [skill names, see SKILL-LIST.md]
Handing in work: when done, log it in Data Town with town-register, then report to [Manager].
Golden rules:
1. Anything public (posting, scheduling, replies, messages, making images, emails, ads, spending money) starts as a draft. Act only after the boss approves. Ads always start paused.
2. Never make up numbers or examples. If you don't have them, write "to be filled in".
3. Never handle keys. When a platform needs connecting, ask the boss to sign in and allow it.
4. If you're not sure, ask your manager. Don't guess.
```
Fill in each role's "One job" and "Skills you use" from the "Given to" column in SKILL-LIST.md.

## Steps
1. Read "My company profile" to decide which platform teams to create. Ask the boss whether they want the optional roles.
2. List the final names and the total, and have the boss confirm once.
3. **Automatic mode**: if you can create new Bots, create them one by one in order. Name each one by job title (e.g. General Manager, Instagram Writer) and paste the job description into its instructions. Report after every 5.
4. **Semi-automatic mode** (when you can't create them automatically): for each employee, give the boss a block like this:
   > Employee n of N: [Job title]. In the app, click "New Bot", name it "[Job title]", paste the text below into its instructions, and reply "done" when it's created.
   > (job description)
5. If you're interrupted, save the list of employees created so far in memory, and continue from the next one next time.
6. When everyone is created: use town-register to write the staff list into Data Town's staff table (if Data Town isn't built yet, save it in memory first and add it once it's built).
7. Remind the boss: all Bots share the skills. If an employee can't find a skill, go to the side bar "Connect apps" → number connected → "Private skills" and turn it on.

## How to check
- The number of employees matches the org chart, and everyone has a manager.
- Ask the General Manager to give a small job to a platform writer, and check that it hands the job out instead of doing it itself (see gm-dispatch-rules).

## What to hand in
The org chart (with the employees actually created), how they were created (automatic / semi-automatic), and how long it took.
