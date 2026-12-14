# Install guide: moving your AI employees into Claude Code

> Written for first-timers. One step at a time; finish a step before reading the next.
> For words you don't know, see the "Mini dictionary" at the bottom.
> ⚠️ **Never paste keys, passwords or verification codes into the Claude Code chat.**

---

## 1. Get your accounts ready
- You need a Claude plan that includes Claude Code (a paid plan). Plans and prices are whatever the official website says.
- Following flow 0 of the main guide, sign up for the "must connect" platforms and your social accounts. In Claude Code you only need to connect **Zernio**, **Notion** and **Atlas Cloud** at first; connect the others when you reach that flow.
- You sign up and pay yourself; the AI won't click those for you.

## 2. Install Claude Code
- Install and sign in by following the official guide: https://code.claude.com/docs/en/quickstart
- If you've never used a "terminal", the official help shows how to open one: https://code.claude.com/docs/en/terminal-guide
- When it's installed, type `claude --version` in the terminal. If you see a version number, it worked.

## 3. Put the add-on into a "work folder"
- Make a new folder on your computer, for example `My AI company`.
- Copy **everything** inside the "Claude Code add-on" folder into it.
- There is a folder called `.claude` (with a dot at the front). Computers sometimes hide it, but it must be copied too.
  - Mac: in Finder, press `Command + Shift + .` (period) to see hidden files.
  - Windows: in File Explorer, open "View" at the top and tick "Hidden items".

## 4. Install the skills (the employees' handbooks)
The skills go into `~/.claude/skills/` on your computer (meaning: the `.claude/skills` folder inside your user folder).

**Option A: use the install script (it asks first, and never overwrites your existing files)**
- Mac: open the terminal, type `cd ` (cd followed by a space), drag the "My AI company" folder into the terminal and press Enter. Then type `bash install.sh` and press Enter.
- Windows: in the "My AI company" folder, hold Shift and right-click, choose "Open in Terminal" or "Open PowerShell window here", type `powershell -ExecutionPolicy Bypass -File .\install.ps1` and press Enter.
- The script asks "Start now?". It only starts after you type `y` and press Enter.
- If you already have a skill with the same name, the script **skips** it instead of overwriting it, and tells you at the end which ones it skipped.

**Option B: copy them yourself**
- Copy the 44 folders inside `skills` one by one into `~/.claude/skills/`.
- The folder name is the skill name. **Don't rename them.**

## 5. Open Claude Code and let the AI guide you
- In the terminal, go into the "My AI company" folder (with `cd`, the same as step 4), type `claude` and press Enter.
- The first time you open Claude Code in this folder, it asks whether you trust the folder. Choose trust.
- 📋 Copy all of this and paste it into Claude Code:
```
Read AI-guide-me-ClaudeCode.md and walk me through it one step at a time.
```
- Then do what the AI says. It explains one thing at a time; reply "done" when you've finished.

## 6. Connect the platforms (Zernio, Notion, Atlas Cloud)
The AI will guide you, but **you type the commands in the terminal yourself**.
- The command looks like this: `claude mcp add --transport http name URL`
- **Use these names**: `zernio`, `notion`, `atlascloud`; when you reach flow 7, also `resend` for sending emails (all lowercase). That way the add-on's "always ask you before posting, making images or sending emails" setting works.
- **URL**: look in each platform's official help for the "Claude Code" or "MCP" setup URL. We don't fill it in for you, because URLs can change.
- When they're added, type `/mcp` in Claude Code, then follow the screen to sign in and authorize.
- If a platform asks for a key: set it up in the terminal the way **the platform's official help** says. **Don't paste it into the Claude Code chat.**
- Official help: https://code.claude.com/docs/en/mcp
- Data Town in flow 8 uses Supabase: connect it in Claude Code following Supabase's official help.

## 7. First test run (drafts only, nothing is sent)
The AI will walk you through a few small tests:
1. Tell the General Manager: "Please write a first draft of a [platform] post about [topic]."
2. Open the `Job tickets/` folder. There's a new job ticket; at the bottom it says who gave it to whom and who handed it in.
3. Open the `Drafts to review/` folder and you'll see the draft.
4. Ask the General Manager for "today's daily report", and look in `Daily reports/`.

If you got this far, your AI company is open for business!

## 8. How to use it every day
- Tell the General Manager whatever you need; it hands it to an employee.
- Look at `Drafts to review/` once a day and tell the General Manager which ones are OK and which need changes.
- If you want a daily report written automatically, see `Scheduling.md`.

---

## Mini dictionary
- **Claude Code**: an AI assistant program that can read files on your computer and do things for you.
- **Terminal**: a black (or white) window where you type commands to your computer.
- **Skill**: an employee's handbook; it teaches the AI how to do one job.
- **Subagent**: an "employee" in Claude Code. Each employee has one file in `.claude/agents/`.
- **MCP**: the "plug" that connects Claude Code to other platforms (like Zernio and Notion).
- **Key (API key)**: a string like a password; it's the key to your platform account. Only enter it on the platform's official screen; never give it to anyone or paste it into a chat.
- **Authorize**: you agree to let Claude Code use your platform account.
- **`~` (tilde)**: means "your user folder".
