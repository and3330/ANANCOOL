# Flow 3 | Bind skills and roles

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).


---

## 🎯 What this step does

It tells each employee "which skills you are responsible for", and checks that the employee can really see those skills. Once they are bound, the General Manager knows who to give each job to.


---

## 📁 What's in this folder

- `01_What this step does.md` (this file)
- `03_Skill-role map.md`: who each of the 44 skills is given to and which platforms it needs; plus each role's list of skills.


---

## 🧰 Before you start

- Everything in flow 2 is ticked (all employees are created).
- Good to know: skills live in **one skill library shared by all Bots**. "Binding" = writing the skill names into an employee's instructions and making sure that employee is allowed to use them.


---

## 🗣️ Messages for Grok Bot

**① Drag `03_Skill-role map.md` into the chat box and paste**

> No files on your computer (only the GitHub link)? No need to drag. In the message below, replace the file name with "this URL: https://raw.githubusercontent.com/and3330/ANANCOOL/main/en/advanced/%E2%91%A2%20Files%20for%20your%20AI/03_Bind%20skills%20and%20roles/03_Skill-role%20map.md" and paste it.

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_Bind-the-skills.txt`)

```
Please read section 2 of 03_Skill-role map.md. Following the table, change "Skills you use: bind in flow 3" in each employee's instructions to its own skills plus the skills for everyone (town-register, deliverable-handoff, kb-lookup-writeback). For the platform teams' writers and schedulers, only use the platforms I actually have. Update 5 employees at a time and report the names when done. If you can't edit employee instructions directly, give me a block of text to paste for each one, and I'll reply "done" after pasting.
```

**② When all are updated, paste**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Check-every-employee.txt`)

```
Please check each employee one by one: do its instructions include every skill name it should have, and are those skills all in the skill library? Make one table: Employee | Number of skills bound | Missing.
```

**③ Spot-check 3 employees. Say this to that employee Bot itself**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Spot-check-3-employees.txt`)

```
Which skills are you responsible for? For each one, tell me in one sentence when you use it.
```


---

## 🆘 If something goes wrong

- An employee says "I can't find a skill": in the app's side bar, go to "Connect apps" → "Private skills" and turn that skill on for this Bot.
- A skill name is misspelled: tell Grok Bot "The skill name for ___ is wrong. Fix it using the map."
- You don't run a platform: you don't need that platform's writer or scheduler, so there's nothing to bind.


---

## ✅ What you should see when done

- ☐ In Grok Bot's check table, the "Missing" column is empty for every employee.
- ☐ The 3 employees you spot-checked all named their skills and what they're for correctly.
- ☐ The General Manager can explain the split, like "scheduling goes to the schedulers, comments and messages go to the Inbox Manager, stats go to the data analyst".
- ☐ Section 3 of the map: you know which employees switch to manual mode for platforms you didn't connect.

All ticked → open `04_First test run`.
