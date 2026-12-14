# Scheduling: getting your AI employees to start work at a set time every day

> This file only covers methods that the official Claude Code documentation really describes. The official link is at the end of each section. Button names follow the official help and may change.

## First, remember three limits
1. **The computer must be on and awake.** If it's asleep or off, that run doesn't happen.
2. **You must have signed in to Claude Code first.** If you haven't, the scheduled run fails.
3. **When a schedule runs on its own, it only writes drafts and reports, and never sends anything out.** Posting, replying and spending money always wait until you come back and say "OK". (Section 4, point 6 of `CLAUDE.md` already says so.)

---

## Method 1 (recommended): "scheduled tasks" in the Claude desktop app
Official help: https://code.claude.com/docs/en/desktop-scheduled-tasks

**Good for**: writing the "daily report" automatically every morning, tidying the approval list.

**Why we recommend it**: it runs on your own computer, so it can read the skills you installed in `~/.claude/skills/` and the files in this folder.

1. Open the Claude desktop app (Claude Desktop) and go to the **Code** tab.
2. Find **Scheduled** on the left (some versions call it **Routines**) and click **New task**.
3. Fill in:
   - **Name**: for example "Daily report"
   - **Instructions**: paste the text below, and choose the work folder where you put the add-on
   - **Schedule**: choose **Daily** and pick a time
4. In the toolbar of the Instructions box, set the **permission mode** to **Accept edits** (meaning: only edits to files in this folder are allowed automatically; everything else still asks).
5. Click **Create**. When it's created, click **Run now** once to test it. When it asks "allow this?", only allow things like reading and writing files; never allow anything to do with Zernio, Atlas Cloud and Resend.

📋 Copy all of this and paste it into Instructions:
```
You are the General Manager. Following "5. Daily report" in CLAUDE.md, read Job tickets/, Drafts to review/ and Approved/,
write today's daily report and save it as Daily reports/today's date.md.
This is an automatic schedule and nobody is at the computer: only read files and write the report. Don't post, schedule, reply, send messages, make images, send emails, run ads or spend money.
If it's already past 8 pm, just write one line "today's report, late run" and list how many items are waiting for approval.
```

**Notes from the official help**:
- It only runs while the desktop app is open and the computer is awake; if the computer is asleep, it's skipped.
- After the computer wakes up, the official help says it runs once for "the most recently missed time", so a 9 am task might run in the evening (the last line above guards against that).
- The desktop app settings have **Keep computer awake**, which you can turn on; but closing a laptop lid still puts it to sleep.
- Each scheduled task has its own permission mode. If it gets stuck on "allow this?", answer it in that run's chat.

---

## Method 2: `/loop` in the chat (only while it's open)
Official help: https://code.claude.com/docs/en/scheduled-tasks

**Good for**: when Claude Code is open all day and you want a check every so often (for example, look for new comments every hour and draft replies).

- In Claude Code type: `/loop 1h Ask the Inbox Manager to check new comments and save reply drafts in Drafts to review/`
- **Limits**: it stops when you close Claude Code; the official help says recurring tasks end automatically after 30 days.

---

## Method 3: cloud schedules (not recommended for this add-on)
Official help: https://code.claude.com/docs/en/routines

- Good: it runs even when your computer is off.
- **But**: the official help says cloud schedules **can't read the skills in `~/.claude/skills/` on your computer**, and can't read the files on your computer either (employee memory, job tickets, drafts to review). So the add-on's employees can't work normally in a cloud schedule.
- Official help: https://code.claude.com/docs/en/skills (see the part about cloud scheduled tasks)

---

## About `claude -p` (for people who use the terminal)
Official help: https://code.claude.com/docs/en/headless

- The official docs say `claude -p "what to do"` runs once without opening a chat, which suits scripts.
- The official docs say that in a `-p` run, actions that need your approval are **denied** (unless you allowed them in advance). So it won't post behind your back, but it also means it can only do things like reading files and writing reports.
- The official docs say adding `--bare` skips skills, subagents and CLAUDE.md, and doesn't use your subscription login, so **don't add `--bare` with this add-on**.
- **The official docs don't explain how to call `claude -p` on a timer with Mac's launchd, Windows Task Scheduler or cron, so this file doesn't either.** If you want it to run automatically every day, use "Method 1" above.
