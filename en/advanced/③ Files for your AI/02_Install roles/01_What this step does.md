# Flow 2 | Install roles (create the General Manager and employees)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).


---

## 🎯 What this step does

Grok Bot follows the org chart and creates your AI employees one by one: first the General Manager, then the VPs, and last the employees in each department. Every employee gets a "job title, who they report to, and their one job". **Don't bind skills in this step** (that's flow 3).


---

## 📁 What's in this folder

- `01_What this step does.md` (this file)
- `03_Roles/00_Role list.md`: the org chart, the order to create them in, and the job description template for every employee.


---

## 🧰 Before you start

- Everything in flow 1 is ticked (all 44 skills are there).
- Decide first: which social platforms do you mainly run? Do you want the optional roles (Course Designer, Product Line Team)?
- ⚠️ Number of employees = 22 fixed (including the General Manager) + 2 per platform (writer, scheduler) + 1 Meta Posting Specialist if you use Facebook/Instagram + any optional roles you choose (Examples: Threads only, no optional roles = 22 + 2 = 24; Threads, Instagram and Facebook = 22 + 6 + 1 = 29). Creating this many uses up a fair amount of Grok Bot usage. You can spread it over a few days.


---

## 🗣️ Messages for Grok Bot

**① First, let it get to know you (ask everything at once; you can answer only some)**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_Get-to-know-you.txt`)

```
Before you create any employees, please ask me 5 questions: what my business is in one sentence; the correct spelling of my brand name and product names; who my voice sounds like (I'll paste 1–3 old posts); which platforms I mainly use; and the one thing I most want to hand over to AI first. Put the answers together as "My company profile" and save it in your memory. Leave anything I don't answer blank for now; we'll fill it in later.
```

**② Drag `03_Roles/00_Role list.md` into the chat box and paste**

> No files on your computer (only the GitHub link)? No need to drag. In the message below, replace the file name with "this URL: https://raw.githubusercontent.com/and3330/ANANCOOL/main/en/advanced/%E2%91%A2%20Files%20for%20your%20AI/02_Install%20roles/03_Roles/00_Role%20list.md" and paste it.

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Read-the-role-list.txt`)

```
Please read 03_Roles/00_Role list.md. Use my company profile to decide which platform teams to create, and ask me first whether I want the optional roles. First show me the final list of employees and the total number. Start only after I say "OK".
```

**③ After you confirm the list, paste**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Create-the-employees.txt`)

```
OK. Please create them one by one, in the order given. Fill in each employee's instructions from the job description template in the role list, and for "Skills you use" write "bind in flow 3". If you can create new Bots yourself, go ahead. If you can't, give me a block of text to paste for each employee, and I'll reply "done" after I create it. Report your progress after every 5 employees.
```


---

## 🆘 If something goes wrong

- Grok Bot says it can't create Bots by itself: use the text it gives you, and in the app click "New Bot" to create them one by one (semi-automatic mode).
- You need to stop halfway: say "Stop for now, and remember which employee we reached." Next time, say "Continue creating employees."
- Wrong or extra employees: before you say "Delete ___", double-check the name. Deleting can't be undone.


---

## ✅ What you should see when done

- ☐ The employee list matches what you confirmed, and the total is right (22 fixed (including the General Manager) + 2 per platform (writer, scheduler) + 1 Meta Posting Specialist if you use Facebook/Instagram + any optional roles you choose).
- ☐ You can see every employee Bot in the app, named after its job title (for example "General Manager", "Instagram Writer").
- ☐ The list includes a "Business Development Assistant" (needed for finding customers in flow 7).
- ☐ Open any one of them: its instructions include the job title, who it reports to, its one job, and the 4 golden rules.
- ☐ Ask the General Manager "Who works under you?" and it names the VPs and every department.
- ☐ "My company profile" is saved in memory (ask Grok Bot "What is my brand name?" and it knows).

All ticked → open `03_Bind skills and roles`.
