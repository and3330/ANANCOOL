# Other platforms (Claude Code, Codex, Manus)

This pack is written for Grok Bot. The skill files use a common format (one folder + one SKILL.md), so Claude Code, Codex and Manus can use them too.
For Claude Code there is also a "Claude Code add-on" that has the employees, the General Manager and the approval rules ready for you.
Below we only list what each platform's official help pages say. Button names may change; the official help is what counts.

### First, find the skills
Using Claude Code: use "③ Files for your AI › Claude Code add-on". It already has the skills, the employee files and the install guide.
Using Codex or Manus: the skills are in "③ Files for your AI › Other platforms › skills".
Each folder is one skill. The folder name is the skill name, so **you don't need to rename anything**.

### Using Claude Code (follow the add-on)
1. Install and sign in by following the official guide: https://code.claude.com/docs/en/quickstart
2. Open "③ Files for your AI › Claude Code add-on › Install guide.md" and follow it step by step. The add-on has: 44 skills, 25 employee files (subagents, plus 2 optional ones in `Unused employees/`), the General Manager instructions (CLAUDE.md), folders for job tickets and drafts, and a setting that makes Claude Code ask you every time before it uses Zernio, Atlas Cloud or Resend.
3. If you want the AI to guide you: open Claude Code in the add-on folder and paste "Read AI-guide-me-ClaudeCode.md and walk me through it one step at a time."
4. If you only want the skills, not the employees: copy every folder inside the add-on's "skills" into `~/.claude/skills/` on your computer (every project can use them), or into a project's `.claude/skills/`.
5. Check they are installed: ask Claude Code "What skills are available?" and you should see the skill names. You can also type `/skill-name` to call one directly.
6. Connect platforms (like Zernio, Notion, Atlas Cloud): type `claude mcp add --transport http name URL`, using the MCP URL from that platform's official help. Then type `/mcp` and sign in on the screen.
7. Where it says "paste to Grok Bot": paste it into the Claude Code chat instead.

### What Claude Code can do (from the official help)
- **Skills**: it reads skills in `~/.claude/skills/` (all projects) or a project's `.claude/skills/`. Official help: https://code.claude.com/docs/en/skills
- **Employees (subagents)**: one file per employee in `.claude/agents/`. The main chat hands work to it; it does the work in its own separate context and hands the result back to the main chat. The file can list `skills:` so those skills are loaded when it starts. Official help: https://code.claude.com/docs/en/sub-agents
- **General Manager instructions**: a project's `CLAUDE.md` is read every time it starts. The add-on uses it to make the main chat the General Manager. Official help: https://code.claude.com/docs/en/memory
- **Connect platforms**: it uses MCP to connect platforms like Zernio, Notion and Atlas Cloud. Official help: https://code.claude.com/docs/en/mcp
- **Ask you first**: you can set certain tools to ask you every time before they are used. The add-on sets Zernio, Atlas Cloud and Resend to always ask. Official help: https://code.claude.com/docs/en/permissions
- **Schedules**: scheduled tasks in the Claude desktop app run on your computer and can read the files and skills on it. Official help: https://code.claude.com/docs/en/desktop-scheduled-tasks

### What Claude Code can't do, or does differently (from the official help)
- **No always-on employees**: a subagent only works when it is called, and stops when it's done; every new chat starts fresh. The add-on gives each employee a notes file in `Employee memory/`.
- **Employees don't message each other**: a subagent hands its result back to the main chat, and the General Manager passes it on. The add-on writes hand-offs in the same job ticket.
- The official "agent teams" feature lets teammates message each other, but it is experimental and off by default, and the add-on does not turn it on. Official help: https://code.claude.com/docs/en/agent-teams
- **No Grok Bot approval cards**: instead, the draft goes in the `Drafts to review/` folder, you say "OK" in the chat, and you answer Claude Code's own "allow this?" question.
- **Desktop schedules**: the desktop app has to be open and your computer awake. If the computer is asleep, that run is skipped; when the computer wakes or the app opens, it runs once to catch up (only the most recent missed run).
- **Cloud schedules**: they run in the cloud, even when your computer is off, but can't read the files and skills on your computer. Official help: https://code.claude.com/docs/en/routines
- **Usage**: what subagents use counts toward your same plan limits.
- **Signing up, paying, keys**: you still do these yourself. Set keys only the way the platform's official help says, never in the chat.

### Using Codex
1. Install it by following the official guide: https://learn.chatgpt.com/docs/codex/cli
2. Install the skills: copy every folder inside "skills" into `~/.agents/skills/` (all your projects can use them), or a project's `.agents/skills/`.
3. Check they are installed: type `/skills`, or type `$` to bring up the skills. If they don't show, restart Codex.
4. Connect platforms: type `codex mcp add name --url URL`. For platforms that need a sign-in, also type `codex mcp login name`.
5. Where it says "paste to Grok Bot": paste it into the Codex chat instead.
6. Roles (employees): paste the "Copy all of this" instructions from the role file into the chat and ask it to work as that role.

### Using Manus
1. Install a skill: click "Skills" on the left → "+ Add" → "Upload a skill", and upload one skill folder (or a .zip of it). One at a time.
2. Use a skill: type "/" in the chat box and pick the skill.
3. Connect platforms: go to Settings → Integrations → Custom MCP Servers, click "Add Server" and enter the platform's official MCP URL. If it needs a key, enter it only on this settings screen.
4. Where it says "paste to Grok Bot": start a new task and paste it into the chat box.
5. Roles (employees): make one Project per role and paste the role file's instructions into the Project's main instructions.
6. Schedules: click "Automations" → "Create" → "Schedule".

### Whatever platform you use
- Keys and passwords only go on the platform's official sign-in or settings screen. Never paste them into the chat.
- Where a skill says "authorization card" or "masked input box", on other platforms that means "the official sign-in screen" or "the key field on the settings screen".
- "Creating employees", "binding skills" and "routines" are Grok Bot features. On other platforms use the alternatives above; the steps will differ from the guide.
