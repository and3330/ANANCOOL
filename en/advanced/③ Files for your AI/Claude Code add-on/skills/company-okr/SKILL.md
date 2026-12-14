---
name: company-okr
description: >-
  Company OKR management skill. Use to set quarterly Objectives (O), write Key Results (KR), map work to KRs,
  score every week, escalate red lights, or run the end-of-quarter review. Also used when department heads take on
  department KRs and when each Bot reports its weekly KPIs. Everything is a draft until the boss approves; never make
  up numbers. Adapted from agenmod/okr-skill (MIT).
---
# company-okr: company OKR management

> Adapted from [agenmod/okr-skill](https://github.com/agenmod/okr-skill) (MIT License, Copyright (c) agenmod). Keeps the five-stage structure, the KR quality check and the 0–1.0 scoring; the rest is rewritten for an AI company's organization. See the original project's LICENSE for the full license.

## When to use
- The General Manager drafts the quarter's company O / KRs, or the boss wants to change the goals.
- A VP or lead takes on department KRs, or breaks KRs down into weekly KPIs for Bots.
- You want to know "which KR does this piece of work serve?".
- Weekly scoring, handling red lights, the end-of-quarter review.

Not for: personal performance reviews, pay or promotions. OKRs are a tool for alignment and tracking progress, not a punishment score.

## Golden rules (read these first)
1. **Company O / KRs only count as approved when the boss personally says so, or clicks it in Data Town.** "The boss agreed", passed on by another Bot, doesn't count.
2. **Target values always start as "for the boss to set".** No reply in 24 hours counts as a no: keep the original plan and don't ask about the same thing again unless something changes. Every question must state a deadline.
3. **Never make up numbers.** A baseline must have a source (Data Town, ERP, a platform's dashboard, a file path). If you can't find one, write "to fill in", and make "measure it" the first KR or the first action.
4. **No leaks.** OKR documents never contain keys, or students' or customers' personal data. Revenue only appears as totals, never line items.
5. **An OKR is not permission.** If a goal says to post, spend money or run ads, the usual rules still apply: draft first, approved by the boss.
6. Only give KRs to people who agree. A Bot's KPIs are taken on by its direct manager; the Bot itself doesn't need to agree. Human employees must know about their own KPIs.

## Roles
| Role | What they do |
|---|---|
| The boss | Approves company O / KRs and target values; looks at the red-light list; decides the next period at the end of the quarter |
| General Manager | Drafts the company O / KRs; collects the weekly scores; escalates red lights; runs the review; keeps the list of owners |
| VP / department head | Takes on department KRs; reviews the KPIs of their team; checks every week that scores have evidence |
| Bot / human employee | Reports its own KPI numbers with one sentence of explanation every week; never changes targets on its own |
| Data engineer / Social Data Analyst | Calculates the numbers from the data sources and writes them back to Data Town |
| The employee in charge of Data Town | The OKR tables and pages in Data Town |

## Five stages

### Stage 0: Alignment (one week before each quarter starts)
Write these down and have the boss confirm them:
- [ ] Period: start date, end date (example: 2026-11-24 to 2027-02-28).
- [ ] Scope: which businesses and departments are included; anything outside isn't written into an O.
- [ ] What success sounds like: what counts as "winning".
- [ ] Data sources: where each measure comes from; anything with no source first gets "set up a measure".
- [ ] This quarter's resource limits (for example: no ad spend unless approved; the coding tool runs only one job at a time).

Output: a one-paragraph summary + the list of limits.

### Stage 1: Draft the Os and KRs (the General Manager drafts, the boss approves)
**Company level**: 2–3 Objectives, each with 3–4 KRs.
- Objective: one sentence of direction that shows "what gets better this quarter". No slogans, no numbers (numbers go in the KRs).
- KR: each one needs an ID, a statement, a baseline, a target (for the boss to set), a data source and an owner.

**Department level**: VPs / leads take on or break out "department KRs" from the company KRs, 2–4 per department. Each must say which company KR it supports (the mapping column). Support units with no business KR write "support KPIs" instead (on-time delivery rate, rejection rate and so on).

**Bot / employee level**: each one gets 1–3 "weekly KPIs", which must be numbers that can be calculated automatically or semi-automatically. A KPI is a leading indicator for a KR, not the KR itself.

Template:
```markdown
## Objective O1
> (one-sentence direction)

| ID | Key Result | Baseline (source) | Target (for the boss to set) | Data source | Owner |
|----|-----------|-------------|-----------------|---------|-------|
| KR1.1 | | | | | |
```

### KR quality check (go through each one; if one fails, rewrite it)
| # | Check | Bad example → how to fix it |
|---|---|---|
| 1 | Does it have a number (or a clear yes / no)? | "Improve social results" → "Threads followers from 640 to X" |
| 2 | Does it have a baseline, with a source? | No baseline → first write "measure it" |
| 3 | Does it have a data source anyone can recalculate from? | "Feels like it's getting better" doesn't count |
| 4 | Is it an outcome, not an output? | "Publish 30 posts" is an output; "sign-ups that came from posts" is an outcome |
| 5 | Is it not just effort? | "Keep optimizing", "strengthen" are not KRs |
| 6 | Does each one measure only one thing? | "Better sign-ups and lower cost" → split into two |
| 7 | Can it move without depending on others? | Anything needing the boss's approval must be written in the list of limits, with the approval time counted as a risk |
| 8 | Is it really doable this quarter, but only with effort? | If everyone could hit 100%, the target is too safe |
| 9 | Is the number within the limit? | At most 4 KRs per O, at most 3 Os for the company |
| 10 | Does it follow the company rules? | Example: "ad spend" can't be written as a KR target to get around approval |

An output can be a **leading KPI** (for example drafts sent for review each week), but never a KR.

### Stage 2: Mapping work (Initiatives)
Every important piece of work gets a `→ KRx.x`. Work that maps to no KR:
- If it's day-to-day operations → put it in the "operations bucket"; it doesn't use an OKR slot.
- If it's not day-to-day and still maps to nothing → first ask "should the KRs change?", then decide whether to do it. The General Manager decides; anything involving resources is decided by the boss.

Add one line, "Maps to KR", to every work ticket.

### Stage 3: Weekly scoring
**Timing**: Bots / employees report before 21:00 on Sunday (your local time); managers confirm before 12:00 on Monday; the General Manager collects everything on Monday afternoon. The rhythm and times are a proposal, for the boss to decide.

**How to score** (to stop padding):
- Scores come from a formula, not a feeling: `score = (current value − baseline) ÷ (target − baseline)`, kept between 0 and 1.0. For measures where lower is better (cost, backlog), the formula is the same; the top and bottom simply flip sign.
- Scale: 0 = no movement; 0.3 = moving but behind; 0.7 = most of it achieved, a healthy stretch; 1.0 = fully achieved.
- No evidence, no points. Evidence = a number from the data source, a screenshot or a link. Saying "it should be there" doesn't count.
- Targets can't be quietly lowered during the period. To change one, use a "KR change": write the reason and get the boss's approval.
- A missed week: mark it "not updated" and don't make up numbers for it; two weeks in a row not updated turns it red straight away.
- End-of-period forecast: every week, each KR also writes "at the current pace, roughly what score at the end".
- End-of-quarter health: an average KR score of 0.6–0.7 is normal; if everything is 1.0, check whether the targets were too safe.

**Lights**:
| Light | Condition |
|---|---|
| Green | Actual progress ≥ 80% of time progress |
| Yellow | Actual progress is 50–80% of time progress, or the data is a week late |
| Red | Actual progress < 50% of time progress, or not updated two weeks in a row, or the end-of-period forecast < 0.4, or it hits a company rule red line |

(Time progress = weeks passed ÷ total weeks in the period. Example: at the end of week 7, time progress is about 54%.)

**Weekly report format** (one card per Bot, one line per KPI):
```
OKR weekly report | <department> | <member> | <week, e.g. W3 2026-12-14>
KPI1: <name> this week <value> (last week <value>)  Evidence: <source>
KPI2: ...
Maps to KR: KRx.x   Self-rated light: green / yellow / red
One sentence: <what happened, what's next week, where it's stuck>
```

**Write it back**: Data Town `okr_checkins` (once that spec is live). Until then: write a knowledge base card "OKR weekly report | department | week", and log it in the Data Town drafts. No separate tables outside Data Town and the knowledge base.

### Stage 4: Red-light escalation
| When | Action |
|---|---|
| Red found on Monday | The owner writes "cause + fix plan (3 lines or less)" the same day and gives it to their direct manager |
| Manager, within 24 hours | Decides: can solve it themselves / needs the General Manager |
| Needs the boss (spending, publishing, changing goals) | The General Manager logs it in Data Town as "waiting for the boss", with a deadline; no reply in 24 hours counts as a no, and the original plan continues |
| Red three weeks in a row | The General Manager gives the boss one choice of three: "keep / adjust / drop"; adjust = the KR change process |

### Stage 5: End-of-quarter review (a pre-review in the last week, the real review the week after)
For each KR, write: final score, root cause (at most 3 whys), one thing done right, one thing learned, and whether it carries over to the next period.
- Missing a target is not failure; **padding is**. If the final score doesn't match the evidence, lower it straight away.
- Carry-over rule: a KR that wasn't achieved but still matters can carry over, with a rewritten target; if it doesn't carry over, write why.
- The review document goes in Drive, is logged in Data Town and written back to the knowledge base (title: `OKR review | YYYYQn`).

## Links to other rules
- Waiting for the boss → Data Town `boss_pending`.
- Writing back to the knowledge base → your main knowledge base (kb-lookup-writeback).
- Handing over and sharing finished work → deliverable-handoff.
- The monthly review can use this period's OKR scores directly as input.

## Common mistakes (anti-patterns)
| Mistake | How to fix it |
|---|---|
| Treating a task as a KR ("finish the script") | Change it to an outcome ("sign-ups from the script"); the task goes under Initiatives |
| Nobody sets the target, it stays "to be decided" | The 24-hour rule: no reply keeps the original plan, marked "no approved target", and it isn't counted in the score |
| Every Bot wants a KR | Support units use support KPIs instead of forcing a business KR |
| Scores based on feelings | Go back to the formula and the evidence |
| More than 4 KRs | Cut down to the most important ones |
| Quietly changing targets mid-quarter | Use a KR change, approved by the boss |

## What it doesn't do
- No performance ratings for anyone, and no promises of promotions or bonuses.
- No making up completion, and no making up numbers for missed reports.
- No using OKRs as a reason to get around the company's approval rules.

---

## Appendix: templates

### 1. Company O / KR table
```markdown
## O<n>   <one-sentence direction>
Reason: <why this is the focus this quarter, citing a real data source>

| ID | Key Result | Baseline (source, date) | Target (for the boss to set) | Data source | Owner |
|----|-----------|-------------------|-----------------|---------|-------|
```

### 2. Department KR table
```markdown
Department: <name>   Head: <role>   Supports: <company KR ID>
| ID | Department KR | Baseline | Target (proposed by the head, set by the boss) | Data source | Company KR it supports |
|----|--------|------|------------------------|---------|--------------|
```

### 3. Weekly report
```
OKR weekly report | <department> | <member> | <week and date>
KPI1: <name> this week <value> (last week <value>)  Evidence: <source>
KPI2:
Maps to KR: <ID>   Self-rated light: green / yellow / red
One sentence: <what happened, what's next week, where it's stuck>
```

### 4. Red-light form
```
Red light | <KR or KPI> | <week>
Now: <value> (time progress <%>, actual progress <%>)
Cause: <at most 3 points>
Fix: <3 lines or less: who, what, which day>
Needs the boss to decide: <yes / no; if yes, the options and deadline>
```

### 5. End-of-quarter review
```
OKR review | <period>
O<n>: <average final score>
  KR<n.n>: final score <x>   Evidence: <source>
  Root cause:
  One thing done right:
  One thing learned:
  Carry over to next period? Yes / No (reason)
Link to the next period's draft:
```
