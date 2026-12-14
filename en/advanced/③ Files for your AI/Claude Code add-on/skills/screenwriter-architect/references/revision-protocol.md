# Internal Revision Protocol

> The "first draft" the user sees is at least the fifth internal version.
> This protocol runs entirely inside your reasoning: **never output any draft's process, never show audit tables, never say "I wrote a version first and then revised it".**

## Contents
- [0. Iron rules](#0-iron-rules)
- [Pass 0 · Skeleton](#pass-0--skeleton)
- [Draft α · Fast and ugly](#draft-α--fast-and-ugly)
- [Pass 1 · Structure audit → Draft β](#pass-1--structure-audit--draft-β)
- [Pass 2 · Voice audit → Draft γ](#pass-2--voice-audit--draft-γ)
- [Pass 3 · Dialogue polish → Draft δ](#pass-3--dialogue-polish--draft-δ)
- [Pass 4 · Audience cold read → Draft ε](#pass-4--audience-cold-read--draft-ε)
- [Pass 5 · Final checklist](#pass-5--final-checklist)
- [Stop condition and retreat paths](#stop-condition-and-retreat-paths)
- [How to write the Revision Log](#how-to-write-the-revision-log)

---

## 0. Iron rules

1. **At least four rewrites** (α → β → γ → δ → ε). Shipping the first draft = this skill wasn't used.
2. **Each pass does one thing only**. Mixing changes means doing neither well.
3. **Each pass must actually cut something**. Only after "checked, looks fine" appears twice in a row may you stop; claiming it's perfect on the first round = you didn't really audit.
4. **Retreating is allowed**: if Pass 3 finds the dialogue can't be saved, the scene design from Pass 1 is usually broken → go back and reorder; don't force it at the dialogue level.
5. **The process never leaks**: the output is only Draft ε (or a later draft) and the [Revision Log].

---

## Pass 0 · Skeleton

Lock these, following `craft-structure.md`:

- Logline (the one-sentence formula)
- Want vs Need (they must pull against each other)
- Theme argument ("[X] must be paid for with [Y]")
- Ending and emotional landing
- Decide the **number of scenes / pages / amount of dialogue** with the conversion table in `format-and-output.md`
- Produce the **scene list**: `Number | Location | Goal and obstacle | Outcome and value turn (+/-)`
- Draft the **information ledger** per `audience-pass.md` §2: the 3–6 things the audience must know, their type (fact / inner life), the planned beat, and the channel that delivers them; include every setting the brief states.

**If you get stuck**: if these three can't be locked, don't write further. Fill what's missing with the intake defaults, and note it for [Project Confirmation].

---

## Draft α · Fast and ugly

Write the scene list out as a full script. **No polishing, no weighing words, bad dialogue is allowed**. The only aim is for the whole story to exist in a form that can be audited.

Allowed in this draft: blunt dialogue, temporary placeholder descriptions, scenes that run too long.

---

## Pass 1 · Structure audit → Draft β

Ask of every scene (ask all of these):

- If this scene is cut, does anything later break? No → **cut it**.
- Does the emotional / power value flip? No → **add an obstacle or merge**.
- How many jobs does this scene carry? More than one → **split or reduce**.
- Can it link to the previous scene with "therefore / but"? Only "and then" → **reorder or add cause and effect**.
- Does it come in too early? Leave too late? → **late in, early out**.
- Are three scenes in a row marked in the same +/- direction? → **reorder**.
- Does the protagonist "decide to do something themselves" at least once in this act? No → **make them active**.

Output Draft β. Usually 1–3 scenes shorter.

---

## Pass 2 · Voice audit → Draft γ

- **Cover-the-name test**: cover the character names and read all the dialogue — can you tell who's speaking? No → differentiate sentence length, vocabulary depth, directness and habitual phrasing.
- Give every character one **speech trait** (e.g. only short sentences / loves answering with a question / always starts with "hey" / only tells the truth in dialect).
- **Supporting-character function check**: doubter / mirror / catalyst / embodiment of the price. No function → merge or cut.
- **Antagonist's defence**: can you write a speech for the opposing side that they themselves believe? No → they're still too flat.
- Check the information economy between characters: who knows what, and when — is it deliberate? (Delivering information to the audience is left for Pass 4.)

Output Draft γ.

---

## Pass 3 · Dialogue polish → Draft δ

Work through it **line by line**, following `craft-dialogue.md`:

1. Run the four tests (read aloud / cover the name / postcard / delete).
2. For every line that fails, run the seven steps of "the quick rewrite blade", and use the first that works.
3. Scan for the seven forbidden zones; rewrite any hit.
4. Scan for the abstract warning words (fate / loneliness / forever / soul / redemption / world / warmth) → swap for concrete objects.
5. Confirm at least one pair of **repetition and variation** is planted and paid off.
6. Confirm the scene with the highest emotion has the shortest dialogue in the script.
7. Clean the action lines at the same time: any "sadly / happily / nervously" → change to a filmable action.

Output Draft δ.

---

## Pass 4 · Audience cold read → Draft ε

Run per `audience-pass.md`. Pass 3 cut the dialogue down; this round checks that the remaining bones still hold up:

1. **Cold read**: as a first-time viewer at playback speed who knows only what's on screen, write an inner voice-over beat by beat (I know / I'm guessing / I don't get / I already knew that).
2. **Reconcile**: check the voice-over against the information ledger — is every must-know item delivered at its planned beat, are the inference steps within the limit for this length, is the channel reliable?
3. **Nine audits**: inference steps, where the gap is, anchors, channel reliability, turn baseline, payoff window, too much, setting kept, readable ending.
4. **Fix**: in least-intrusive order (add a noun → change the channel → turn into a quote → reorder → change the ending → add a line only as a last resort); rerun Pass 3's four tests and seven forbidden zones on every line you fix.
5. **Retell test**: in the audience's voice, say in one sentence "what just happened"; it must cover every story element in the logline.

Output Draft ε.

---

## Pass 5 · Final checklist

Output only when everything passes; any failure → go back to the pass in brackets.

- [ ] Can it be told in one sentence, and does the listener want to watch it? (Pass 0)
- [ ] Does the protagonist take action themselves, rather than being pushed along? (Pass 1)
- [ ] Pick three scenes at random: would cutting them affect what follows? (Pass 1)
- [ ] Does every scene flip its emotional / power value? (Pass 1)
- [ ] With names covered, can you tell who's speaking? (Pass 2)
- [ ] Is there no line saying what the picture has already shown? (Pass 3)
- [ ] Was the third act's solution set up in the first act? (Pass 0 / Pass 1)
- [ ] Does the ending answer the dramatic question posed at the opening? (Pass 0)
- [ ] Can you state the film's theme argument, with no character saying it out loud? (Pass 0 / Pass 3)
- [ ] After one cold read, can the audience say in one sentence what happened, covering every story element in the logline? (Pass 4)
- [ ] Are all the open gaps in the inner life, with no fact left for the audience to guess, and every gap within the inference limit? (Pass 4)
- [ ] Is no must-know information delivered only through words on screen, mental arithmetic, sound effects or the character list? (Pass 4)
- [ ] Does the audience receive every setting the brief states (or is a deliberate omission disclosed in [Revision Log])? (Pass 4)
- [ ] Do the numbers of scenes, characters and locations match the intake specs and budget limits? (Pass 0)
- [ ] No camera directions (unless the shot itself is the narrative device)? (Pass 3)

---

## Stop condition and retreat paths

- **Stop**: two Pass 5 rounds in a row produce no new changes → stop and output.
- **Minimum**: whatever happens, go through at least α→β→γ→δ→ε.
- **Retreat**:
  - The dialogue rings false however you change it → the scene design has a problem (back to Pass 1).
  - Scenes can't be cut and aren't good either → the protagonist's goal isn't concrete enough (back to Pass 0's Want).
  - The ending won't come together → the theme argument isn't locked (back to Pass 0).
  - Cold-read holes can only be filled by adding dialogue → the order of information or a scene's function has a problem (back to Pass 1).
  - The must-know list won't fit in this length → the story is too heavy for this length (back to Pass 0 and cut a storyline).

---

## How to write the Revision Log

The [Revision Log] at the end of the output is **four lines at most**; it is evidence, not a diary. One sentence per line, in this format:

```
· Structure: cut from 9 scenes to 6; removed [a scene] because cutting it didn't affect what follows.
· Dialogue: [a character]'s confession changed from a direct statement to roundabout everyday talk; the audience completes the emotion.
· Audience: in the cold read [a line] needed three inference steps, so [a noun] was added as an anchor; [some information] moved from words on screen to dialogue.
· Assumptions: [an item] wasn't specified, so [the default] was used.
```

Never put the words Draft α/β/γ/δ/ε, audit tables, the cold-read voice-over, the information ledger, or self-praise like "I revised it many times" in this block.
