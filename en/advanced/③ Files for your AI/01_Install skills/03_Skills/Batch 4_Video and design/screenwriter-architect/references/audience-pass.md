# Audience Cold-Read Pass

> Leave the gaps in the heart, not in the events. The audience is willing to work out "why"; they are not willing to guess "what happened".

## Contents
- [0. The core idea](#0-the-core-idea)
- [1. Viewing assumptions and inference limits](#1-viewing-assumptions-and-inference-limits)
- [2. The information ledger](#2-the-information-ledger)
- [3. Three cold-read rules](#3-three-cold-read-rules)
- [4. Nine audits](#4-nine-audits)
- [5. Least-intrusive fix order](#5-least-intrusive-fix-order)
- [6. Retell test and exit conditions](#6-retell-test-and-exit-conditions)
- [7. Case: "Year Seven", 60 seconds](#7-case-year-seven-60-seconds)

---

## 0. The core idea

- The writer has the character list, the backstory and the scene list in their head; the audience has only the screen. The places the writer finds "obvious" are most often where the audience is "completely lost".
- Pass 3 cuts the dialogue down; Pass 4 checks that the bones left after cutting still hold up. They pull in opposite directions, and you need both.
- **Two kinds of gap**:
  - **Inner life** (motive, emotion, the line left unsaid, who really wants what) → may be left open; this is where the poetry comes from.
  - **Story facts** (who is related to whom and how, what happened, where the money or the thing went, what the stakes are, what the rules are) → must be delivered clearly.
- Too little information and the audience is guessing "what happened"; too much and they're waiting for you to finish explaining what they already understood. Either way, they swipe away.

---

## 1. Viewing assumptions and inference limits

**Inference steps** = the number of links the audience must fill in themselves to get from "what I heard / saw" to "what I should understand".
Example: "Your mum called and said thank you." → thanks for what → for the money → the money was sent to his mum → she didn't know before = **3 steps**.

| Finished length | Assumed viewing | Inference limit per gap | Payoff window for deliberate suspense | New story facts per line |
|---|---|---|---|---|
| ≤ 90 seconds | phone, watched once, often muted with subtitles | 1 step | within 1–2 lines (about 5–10 seconds) | 1 |
| 3 minutes | phone, watched once | 1 step (2 steps at the midpoint turn, with a baseline) | within 30 seconds | 1–2 |
| 5–30 minutes | more focused, no rewinding | 2 steps | in the same scene or the next | 2 |
| Feature | focused, information can build up | multi-step puzzles can be designed | within the same sequence, or paid off with a clear setup | — |

If the intake set a viewing situation (festival, classroom demo, big screen), loosen or tighten for that situation; if not, use the table above.

---

## 2. The information ledger

**Draft it in Pass 0, reconcile it in Pass 4.** List what the audience "must know" — take it away and the final beat loses its weight.

```
# | Must-know | Type | Planned delivery (scene · which line / beat) | Channel | Inference steps
1 | For two years he's secretly sent his mum 300 a month | Fact | S01 line 3 | dialogue + bank book | 1
2 | They're saving money to have a baby | Fact | S02 line 2 | dialogue | 0
3 | She doesn't really want a baby | Inner life | S02 last line (inferred back) | dialogue | 1
```

- Usually 3–6 items. More than 5 in a ≤ 90 second film = the story is too heavy for that length; go back to Pass 0 and cut a storyline.
- **There are only two types**: a "fact" must be delivered clearly; only "inner life" may be left open.
- Any setting the user states in the brief (number of years, relationships, place, inciting incident) always goes on the must-know list; anything deliberately left unexplained is disclosed in [Revision Log].

---

## 3. Three cold-read rules

1. **Only the screen counts**: picture, sound, subtitles. Treat the character list, backstory, scene list and logline as if they don't exist — a job written in the character list but never shown on screen doesn't exist.
2. **Playback speed**: each line only gets the few seconds it takes to say; no rewinding. For ≤ 3 minutes, assume muted with subtitles; information delivered only by sound effects counts half.
3. **Write an inner voice-over beat by beat**, one line per beat, using only four marks:

| Mark | Meaning | Verdict |
|---|---|---|
| I know... | information delivered | ✓ |
| I'm guessing... | suspense | answered or deepened within the payoff window ✓; otherwise ✗ (fog) |
| I don't get... | a bad gap | ✗ |
| I already knew that | too much | ✗ (except deliberate repetition and variation) |

---

## 4. Nine audits

| # | Check | Sign of failure | Typical fix |
|---|---|---|---|
| 1 | Inference steps | over the limit in §1 | add a noun, turn it into a quote |
| 2 | Where the gap is | the audience is guessing facts, not working out the inner life | state the fact clearly; move the open space to the inner life |
| 3 | Anchors | stand-ins like "your half", "that money", "a million", when the audience has never heard the noun they refer to | attach the noun the first time it appears |
| 4 | Channel reliability | must-know information is only in: words on screen (documents, phone screens, signs — mostly blurred in AI video), numbers that need mental arithmetic, sound effects only, subtle expressions only, local codes that aren't universal | move it into dialogue or a big action; local codes are only a bonus |
| 5 | Turn baseline | before the flip, the audience doesn't yet firmly believe the thing being flipped — the turn reads as confusion, not surprise | let the baseline line settle first, then flip |
| 6 | Payoff window | deliberate suspense passes the payoff window with neither an answer nor a deepening | pay it off earlier, or add a beat that deepens it |
| 7 | Too much | "I already knew that"; two or more new facts in one line; the turn leaked early; a line says what the picture already showed | cut → delay → split into two beats → turn into action |
| 8 | Setting kept | a setting stated in the brief never reaches the screen | slip it into an existing line with one word (e.g. "Seven years,") |
| 9 | Readable ending | the audience can't say "what happened" in the last beat | swap in an action or sound that needs no reading or arithmetic |

**How far the ending can go**: the meaning can be open; the events can't. "I don't know what happens to them next" = an open ending ✓; "I don't know what just happened" = not written clearly ✗.

---

## 5. Least-intrusive fix order

Apply these in order, and use the first that works:

1. **Add one noun** to an existing line ("your half" → "the baby money, your half").
2. **Change the channel**: words and numbers on screen are said in dialogue or turned into a big action instead.
3. **Turn it into a quote**: have a character pass on what a third person said — the information becomes evidence, not explanation ("Your mum called to thank me for the 300 I send her every month").
4. **Reorder**: move the anchor before the stand-in, and the baseline line before the turn.
5. **Change the ending**: swap an unreadable last beat for a readable action or sound.
6. **Only then add** a line or an image — check the dialogue limits in `format-and-output.md` first; if you truly must add, the order of information is broken (go back to Pass 1).

**Guard rails**
- Any information you add must be a **weapon, evidence or a request** — something this character would really say to the other person at this moment. Pure explanation (As you know, Bob) is not allowed.
- Rerun Pass 3's four tests and seven forbidden zones on any line you fix.
- You are fixing anchors and channels, not adding talk: the total amount of dialogue after fixing should be the same or less.

---

## 6. Retell test and exit conditions

- **Retell test**: when the cold read ends, say in one sentence, in the audience's voice, "what just happened". The retelling must include every story element in the logline; whichever is missing, go back to the ledger and fix that one.
- **Exit conditions**: everything in the ledger is delivered, there is no "I don't get...", and "I already knew that" appears only for deliberate repetition and variation.
- **Retreat**: if a hole can only be filled by adding dialogue → the order of information or a scene's function is broken (go back to Pass 1); if the must-know list won't fit in the length → the story is too heavy for this length (go back to Pass 0).

---

## 7. Case: "Year Seven", 60 seconds

A couple argue about money in the living room; 8 lines, the same number before and after the fix.

| Cold-read voice-over | Before | Problem | After |
|---|---|---|---|
| "Thanks for what?" | Your mum called and said thank you. | 3 inference steps | Your mum called to thank me for the 300 I send her every month. |
| "Which half?" | You said your half, we still can't afford it. | no anchor | You said the baby money, your half still isn't saved up. |
| (never appears) | The brief says "seventh year of marriage" | setting lost | Seven years, and my half of the house money has never been a cent short. |
| "He's sending her money? Why?" | At the end a phone pops up "Received 9.21" | relies on words on screen + mental arithmetic | He carries the bin into the kitchen and leaves the tap running; she works out the electricity bill on a calculator |
| "She doesn't really want a baby?" | Once it's saved, you'll change it to two hundred. | ✓ inner-life gap, 1 step | Keep (only swap "change it" for "change your mind and say") |
