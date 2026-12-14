# How it differs from Grok Bot (honestly)

> This add-on tries to give Claude Code the feel of "AI employees", but it isn't Grok Bot. Below we write down honestly what is the same and what is different.
> It is based on the official Claude Code documentation.

## The same
| Item | Notes |
|---|---|
| 44 skills | The same skill files. Claude Code can install and use them. Writing copy, making carousels and reading stats work the same way. |
| 27 roles | One subagent file per role. Duties, manager and skills all follow the main guide's skill-role map. The 2 optional roles start in `Unused employees/`. |
| The General Manager hands out work | The main chat acts as the General Manager by following `CLAUDE.md` and gives work to the right employee. |
| Draft first, act only after you approve | Anything public goes into `Drafts to review/` first, and only happens after you say OK. |
| Platforms | Zernio, Notion and Atlas Cloud are all connected with MCP; the platforms used in flows 7–12 are connected following each platform's official help. |

## Different
| Item | Grok Bot version | Claude Code add-on |
|---|---|---|
| Employees | Each employee is an always-on Bot with its own chat window | Employees are "subagents". They only come out to work when the General Manager calls them, and finish by reporting back. They don't have their own chat windows. |
| Memory | Each employee remembers for itself | Each employee has a memory file you can see (`Employee memory/`). It reads it when it starts and writes back when it finishes. This depends on the employee following the rules; it isn't automatic. |
| Employees messaging each other | Employees can message each other | Hand-offs are written in the same job ticket (`Job tickets/`) and passed on by the General Manager. Employees don't contact each other on their own. |
| Approval cards | There are draft cards; it's sent only after you tap confirm | No cards. Instead: the draft file in `Drafts to review/` + you saying "OK" in the chat + Claude Code's own "allow this?" question (the add-on sets Zernio, Atlas Cloud and Resend to ask you every time). |
| Schedules | Cloud routines that run even when your computer is off | We recommend scheduled tasks in the Claude desktop app: **the computer must be on and awake, and you must have signed in first**. Cloud schedules can't read the skills and folders on your computer. |
| Working on their own | Employees can act on a schedule | You open Claude Code and call the General Manager, or use a desktop scheduled task to call it. |
| Data Town | Employees log things automatically with town-register | Once Supabase is connected in Claude Code following Supabase's official help, town-register logs things as the skill says; until then, it goes in the job ticket and employee memory. |
| Installing | Drag the zip into the chat | You install Claude Code, copy the skills and connect platforms in the terminal. More steps. |

## Advanced option: the official "agent teams" (experimental, not turned on in this add-on)
Claude Code has an experimental feature called **agent teams**: several Claude Code sessions work together, one as the lead, and teammates each have their own chat, can message each other directly and share a to-do list. This is **the closest thing to Grok Bot employees messaging each other**.
Official help: https://code.claude.com/docs/en/agent-teams

Limits written in the official help:
- It is experimental and off by default; you turn it on yourself in the settings.
- It uses much more of your usage than normal (every teammate is a separate Claude).
- After you close and reopen, teammates don't come back; you have to start new ones.
- Only one team at a time; teammates can't start their own teams.
- Teammates don't get the `skills` preloading from the subagent files (but they can still read the skills you installed).
- It only works in a normal chat; scheduled tasks and `claude -p` runs don't start teams.

So the add-on **doesn't use** agent teams by default. Once you're comfortable and want to try it, read the official help and turn it on yourself; it can use the employee files in `.claude/agents/` as teammates.

## Other official features we looked at but didn't include
- **The subagent `memory` field** (official help: https://code.claude.com/docs/en/sub-agents ): subagents can have an automatic memory folder, but it lives in the hidden `.claude/agent-memory/`, and it doesn't work when the user turns auto memory off. We use the visible, editable `Employee memory/` instead.
- **Hooks** (official help: https://code.claude.com/docs/en/hooks ): a small program can run automatically when an employee starts or finishes, for example to keep a work log. It needs one program for Mac and one for Windows, so this version leaves it out.

## In one sentence
**The skills and workflows are the same; "always-on employees, messaging each other, cloud schedules, approval cards" are simulated in Claude Code with folders and rules. It feels close, but it isn't exactly the same.**
