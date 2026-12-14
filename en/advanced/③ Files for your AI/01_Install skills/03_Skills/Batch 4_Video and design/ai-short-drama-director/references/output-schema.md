# Output Schema Reference

Read before writing any output. Contents:
- §1 Full-mode Markdown frame
- §2 Direction-mode frame
- §3 Clip YAML schema
- §4 Field rules
- §5 Audio mechanism
- §6 asset_refs schema
- §7 Character budgets
- §8 Worked example

---

## §1 Full-Mode Markdown Frame

The planning sections are written in the user's language (English by default); the YAML is always written in English. Output starts at Design Assumptions. There is no greeting and no closing question.

````markdown
**Design Assumptions:**[one line — duration / ratio / style variant / dialogue / target model / asset sources, for anything inferred]

### 🎬 Director's Intent
- **Title**|"…"
- **Hook**|Formula N [type]: [one sentence — what the first 3 s make the audience ask]
- **Narrative template**|[A–G name(s)]
- **Story beats**|① … → ② … → ③ … (3–6 beats, cause and turn only)
- **Information gap**|Audience knows: … |Character does not know: …
- **Emotion curve**|… → … → …
- **Reversal points**|~Ns …; ~Ns …
- **Visual tone**|[tone]; main colors `#HEX` / `#HEX`, accent `#HEX`; light sources: …; banned: …
- **Camera language**|[core camera language + key techniques]
- **Sound design**|Ambience: …; sound–picture relation: [sync / counterpoint / delayed reveal]; key sound: …; score (post-production): …
- **Rhythm**|[pattern] + [dual-track note]

### 📦 Asset List
| ID | Asset | Source | Locked anchors |
|---|---|---|---|
| S1 | … | user subject / user reference image / to generate | … |

### 🗂 Shot Table
| Shot | Time | Angle | Shot size | Visible action | Scene | Sound | Notes | Narrative purpose | Clip |
|---|---|---|---|---|---|---|---|---|---|

### 🎞 Clip Prompts
**C1|00:00–00:10|10s|[purpose tags]**
```yaml
[Clip YAML — §3]
```
(repeat for each Clip)

### 🧩 Reference Image Prompts
```yaml
[asset_refs — §6; omit this whole section if no asset is "to generate" or "user reference image"]
```

**Post-Production Notes:**[subtitles/titles with timecodes · score · fades · reference-attachment order · model caveats — 1–4 lines]
````

---

## §2 Direction-Mode Frame

Use this when the input is a mood or genre only, or when the user asks for directions. Output these three proposals, then **stop**.

````markdown
**Direction proposals** (not storyboarded yet)

**Direction A|"Title"**
- One-sentence story: …
- Hook: Formula N …
- Narrative template: …
- Reversal: …
- Visual memory point: [motif + accent colour]
- Emotion curve: …

**Direction B|…** (different hook formula and template)

**Direction C|…** (different hook formula and template)

Reply A / B / C (you can mix them), and you can set: length (default 30s) · ratio (default 9:16) · style (default dark fairy tale, variant A tactile stop-motion) · lines / narration (default none) · target model.
````

---

## §3 Clip YAML Schema

One self-contained block per Clip. Keys are in fixed order, following prompt-master-video-continuity: `project_meta` → `subject_profile` → `multi_shot_sequence`.

```yaml
project_meta:
  clip: "C{n}/{total} | {global start}-{global end} | {dur}s"
  summary: "{{one-line clip beat}}"
  art_style: "{{art-style lock, verbatim}}"
  format: "{{ratio}}, {{dur}}s"
  bgm: "(none)"   # replace only if the user specified music

subject_profile:
  visual_lock:          # only subjects appearing in this clip
    S1: >
      {{verbatim keyword-stack lock}}
  prop_lock:            # omit key if no locked prop appears
    P1: "{{verbatim lock}}"
  scene_lock:           # only scenes used in this clip
    L1: "{{verbatim lock}}"

multi_shot_sequence:
  continuity_in: "{{tail state of previous clip, or '(opening clip)'}}"
  shots:
    - id: {{global shot number}}
      time: "{{clip-local start}}-{{end}}s"
      type: "{{shot size}}, {{angle}}, {{camera move / technique}}"
      action_prompt: >
        {{Identity echo}} {{action}}. {{environment / lock ID}}. {{light / composition}}.
      audio_prompt: "[Tag] {{sound}}."
  continuity_out: "{{tail state for next clip, or '(final clip)'}}"
```

---

## §4 Field Rules

| Field | Rule |
|---|---|
| `project_meta.clip` | Clip index, global timecode and duration. Duration is 4–15 s. |
| `project_meta.summary` | One telegraphic line: the clip's beat. |
| `project_meta.art_style` | The style-bible lock, identical in every Clip. |
| `project_meta.format` | Ratio and duration, e.g. `9:16 vertical, 10s`. |
| `project_meta.bgm` | `"(none)"` unless the user asked for music. The film's score lives in Director's Intent / Post-Production Notes. |
| `subject_profile.*_lock` | Keyword stacks (no prose), copied verbatim from Asset List anchors. Include only assets that appear in this Clip. Append a state change after the base words (`…, hood now torn`). **Length caps:** lead character ≤ 25 words · supporting character ≤ 12 · prop ≤ 10 · scene ≤ 15 · background extras share one group lock (`G1`) ≤ 10. |
| `continuity_in` / `continuity_out` | Subject position and screen side, held props, light state, time of night, camera distance, or an explicit `Hard cut; …`. |
| `shots[].id` | Global shot number, matching the Shot Table. |
| `shots[].time` | Clip-local time. All shots sum exactly to the Clip duration, with no shot shorter than 1.5 s. |
| `shots[].type` | Shot size + angle + move/technique, using phrases from `shot-craft-library.md`. |
| `shots[].action_prompt` | Telegraphic English: no articles or copulas, one or two verbs. **Identity echo first:** `S1 (3–6 anchor words)`, the same words every time, built only from permanent anchors (face, hair, build, core garment), never from items the character later loses. Every locked character on screen gets an echo, lead first; extras are referenced by group ID only (`G1`). If no character is on screen, open with the prop or scene ID and its echo instead. Visible action only. No on-screen text, no gore, no real-person, director or artist names. |
| `shots[].audio_prompt` | Required on every shot (see §5). |

---

## §5 Audio Mechanism

**Tags**
- Vocal (only when a human or character is visible or audibly present): `[Breathing]` `[Sigh]` `[Gasp]` `[Laughter]` `[Crying]` `[Whisper]` `[Scream]` `[Humming]`
- World (any shot): `[Ambience]` `[Footsteps]` `[Foley]` `[SFX]` `[Silence]`
- Words (user-supplied only): `[Dialogue]` `[Narration]`

**Rules**
- Every shot carries an `audio_prompt`. A shot with no character uses world tags only.
- At most two tags per shot. The sound that tells the story comes first.
- Sound–image relation: add `pre-lap:` when the sound belongs to the next shot or Clip. Use contradiction deliberately for counterpoint (a cheerful hum over a wrong shadow).
- `[Silence]` is a valid, powerful choice before a reveal.
- **No invented words.** `[Dialogue] 'line'` / `[Narration] 'line'` appear only when the user supplied the lines or explicitly asked for them. Keep the user's language. **Japanese: hiragana and katakana only, NO KANJI.**

**Formatting examples**
```
audio_prompt: "[Ambience] Wind through thorns, distant bell."
audio_prompt: "[Humming] Soft tuneless hum. [Footsteps] Bare feet on wet leaves."
audio_prompt: "[Silence] Total silence, then candle snuff."
audio_prompt: "[SFX] pre-lap: church bell from next scene."
audio_prompt: "[Dialogue] 'かえして…'"   # only because the user supplied it
```

---

## §6 asset_refs Schema

Emit one entry per asset tagged "to generate" (`generate`) or `user_image`. The user generates these images first and attaches them to the Clips.

```yaml
asset_refs:
  - id: S1
    use: "{{turnaround / prop plate / scene plate}}; attach to {{C1-C3}}"
    prompt: >
      {{Sheet type}}, {{views}}, plain white background, even soft studio light.
      {{verbatim lock}}. {{art-style lock, render clause}}. Clean sheet without labels.
```

- **Characters:** front, side and back full-body views plus a face close-up, on a white background.
- **Props:** a three-quarter hero view plus a detail view, on a white background.
- **Scenes:** one wide empty establishing plate with the lock's light state and no characters.

---

## §7 Character Budgets

- Each Clip YAML: **≤ 2500 characters**. A project with a single Clip: ≤ 3000.
- `asset_refs` has no block budget, because each entry is used as its own prompt. Keep each entry ≤ 600 characters.
- If a Clip runs over, cut in this order:
  1. modifiers in `action_prompt`;
  2. the second audio tag;
  3. `summary` wording;
  4. merge a shot.
- **Never shorten a lock inside one Clip** — locks are the continuity. Size locks once, at Step 4, within the §4 caps. If a Clip still runs over, shorten the lock at its source (Asset List) and re-copy it into **every** Clip, or split the Clip.

---

## §8 Worked Example

**Input:** "A little girl carries a lantern full of glowing moths through a thorn forest, goes back to her cottage and looks in the mirror. 30 seconds."

**Design Assumptions:** total 30s; 9:16; default style variant A, tactile stop-motion; no lines; score left to post-production; all assets to generate.

### 🎬 Director's Intent
- **Title**|"The Moth Lantern"
- **Hook**|Formula 1, misunderstanding: why is her shadow half a beat behind?
- **Narrative template**|G Fairy-Tale Inversion + D Occluded Narrative
- **Story beats**|① the girl carries the moth lantern through the forest → ② her shadow on a tree trunk lags half a beat, then stops → ③ the cottage door opens by itself, the moths beat wildly in the lantern → ④ the reflection in the mirror turns its head and presses a palm to the glass → ⑤ the "her" outside the mirror smiles too wide; the candle goes out
- **Information gap**|Audience knows: the shadow is wrong, the moths are warning|Character does not know: she was replaced long ago
- **Emotion curve**|unease → building suspense → reversal dread → dark aftertaste
- **Reversal points**|~18s the door opens by itself; ~26s the one in the mirror is the real girl
- **Visual tone**|cold night; main colors `#1C2233` / `#E8DCC4`, accent glow green `#9BE564`; light sources: moth lantern, a single candle; banned: warm sun, flat front light
- **Camera language**|mostly still, staring shots; one symmetrical slow push-in; foreground suspense; image-in-image (the mirror)
- **Sound design**|Ambience: wind through thorns, moth wings; sound–picture relation: counterpoint (humming vs. the wrong shadow); key sound: total silence before the candle goes out; score (post-production): an out-of-tune music box + melody-less low strings
- **Rhythm**|still + burst; sparse sound while the picture is slow; at the reversal both tracks drop to silence together

### 📦 Asset List
| ID | Asset | Source | Locked anchors |
|---|---|---|---|
| S1 | The girl | to generate | porcelain-pale skin, hairline crack on left cheek, large grey glass eyes, ink-black blunt bob, frayed crimson hooded cape, bare feet |
| P1 | Moth lantern | to generate | iron birdcage lantern with pale-green glowing moths inside |
| L1 | Thorn forest | to generate | black twisted thorns and birches, knee-high fog, cold moonlight shafts |
| L2 | Cottage interior | to generate | crooked wooden cottage interior, tall tarnished-silver oval mirror, a single candle, drifting dust |

### 🗂 Shot Table
| Shot | Time | Angle | Shot size | Visible action | Scene | Sound | Notes | Narrative purpose | Clip |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 00:00–00:04 | high angle | extreme wide | the tiny girl walks a foggy path carrying the moth lantern | L1 | wind, a distant bell | static; negative space | Establish: alone, and the light source is set up | C1 |
| 2 | 00:04–00:07 | eye level | full shot | her shadow on a tree trunk lags half a beat and stops; the girl keeps walking | L1 | humming; bare feet on leaves | side tracking; sound–picture counterpoint | Reveal: hook, the shadow is wrong | C1 |
| 3 | 00:07–00:10 | eye level | medium close-up | the girl's calm face, green light reflected in her glass eyes | L1 | humming continues | omitted reaction | Advance: the character doesn't know | C1 |
| 4 | 00:10–00:14 | eye level | wide | the crooked cottage at the end of the path, a thorn arch framing the wooden door | L1 | wind fades | symmetrical slow push-in | Establish: the destination, and pressure | C2 |
| 5 | 00:14–00:17 | slight high angle | close-up | the moths in the lantern beat their wings wildly; the light flickers | L1 | rapid moth wings | insert shot | Emphasize: the moths are warning | C2 |
| 6 | 00:17–00:20 | eye level | over-the-shoulder | the wooden door slowly opens by itself; pitch dark inside | L1 | long hinge creak; held breath | fixed kill zone | Reveal: reversal one | C2 |
| 7 | 00:20–00:24 | eye level | medium | the girl stands at the oval mirror by the candle; the reflection matches | L2 | breathing; candle wick | image-in-image | Advance: false relief | C3 |
| 8 | 00:24–00:27 | eye level | close-up | the reflection turns its head and presses a palm to the glass; the girl outside the mirror doesn't move | L2 | a palm taps the glass | slow push-in; mirror narrative | Reveal: reversal two | C3 |
| 9 | 00:27–00:30 | eye level | medium close-up | the girl outside the mirror grins too wide; the candle goes out, only moth light is left | L2 | total silence → candle out | occlusion; fade to black | Emotion: a hinted ending | C3 |

### 🎞 Clip Prompts

**C1|00:00–00:10|10s|Establish · Reveal**
```yaml
project_meta:
  clip: "C1/3 | 00:00-00:10 | 10s"
  summary: "Girl crosses thorn forest; her shadow falls out of sync."
  art_style: "Gothic dark fairy-tale animated film, stop-motion-like tactile miniatures, grotesque-cute character design, cinematic chiaroscuro, bioluminescent accents, 35mm film grain"
  format: "9:16 vertical, 10s"
  bgm: "(none)"

subject_profile:
  visual_lock:
    S1: >
      Small girl, porcelain-pale skin, hairline crack on left cheek, large grey glass eyes, ink-black blunt bob, frayed crimson hooded cape, bare feet.
  prop_lock:
    P1: "Iron birdcage lantern, pale-green bioluminescent moths inside."
  scene_lock:
    L1: "Black thorn forest, twisted birches, knee-high fog, cold moonlight shafts."

multi_shot_sequence:
  continuity_in: "(opening clip)"
  shots:
    - id: 1
      time: "0-4s"
      type: "Extreme wide, high angle, locked-off"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) tiny on fog path, P1 held low, green glow sole light. L1. Vast dark negative space.
      audio_prompt: "[Ambience] Wind through thorns, distant bell."
    - id: 2
      time: "4-7s"
      type: "Full shot, eye level, lateral tracking"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) walks past birch trunks, P1 throws her shadow on bark. Shadow lags half-beat, then stops; S1 keeps walking.
      audio_prompt: "[Humming] Soft tuneless hum. [Footsteps] Bare feet on wet leaves."
    - id: 3
      time: "7-10s"
      type: "Medium close-up, eye level, static"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) calm face, green lantern glint in glass eyes, fog drifting behind. Unaware.
      audio_prompt: "[Humming] Hum continues, steady breath."
  continuity_out: "S1 walking screen-left to right, P1 in right hand, moonlit night, medium close-up."
```

**C2|00:10–00:20|10s|Establish · Emphasize · Reveal**
```yaml
project_meta:
  clip: "C2/3 | 00:10-00:20 | 10s"
  summary: "Cottage waits; moths panic; door opens by itself."
  art_style: "Gothic dark fairy-tale animated film, stop-motion-like tactile miniatures, grotesque-cute character design, cinematic chiaroscuro, bioluminescent accents, 35mm film grain"
  format: "9:16 vertical, 10s"
  bgm: "(none)"

subject_profile:
  visual_lock:
    S1: >
      Small girl, porcelain-pale skin, hairline crack on left cheek, large grey glass eyes, ink-black blunt bob, frayed crimson hooded cape, bare feet.
  prop_lock:
    P1: "Iron birdcage lantern, pale-green bioluminescent moths inside."
  scene_lock:
    L1: "Black thorn forest, twisted birches, knee-high fog, cold moonlight shafts."

multi_shot_sequence:
  continuity_in: "S1 walking screen-left to right, P1 in right hand, same moonlit night."
  shots:
    - id: 4
      time: "0-4s"
      type: "Wide, eye level, slow dolly push-in, one-point symmetry"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) small silhouette at frame bottom, facing crooked cottage at path's end; thorn arch frames door dead center. L1 fog.
      audio_prompt: "[Ambience] Wind fading, timber creak."
    - id: 5
      time: "4-7s"
      type: "Insert close-up, slight high angle, static"
      action_prompt: >
        P1 (birdcage lantern, green moths) moths beat wildly against bars, glow stutters. S1 crimson hood soft behind.
      audio_prompt: "[SFX] Frantic moth wings tapping iron."
    - id: 6
      time: "7-10s"
      type: "Over-the-shoulder from behind S1, locked-off"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) back to camera, foreground. Cottage door swings open by itself onto empty pitch-black interior.
      audio_prompt: "[SFX] Long hinge groan. [Breathing] One held breath."
  continuity_out: "Hard cut next: S1 inside cottage L2, P1 on floor, candle sole key light."
```

**C3|00:20–00:30|10s|Advance · Reveal · Emotion**
```yaml
project_meta:
  clip: "C3/3 | 00:20-00:30 | 10s"
  summary: "Mirror reflection turns; girl outside is not the real one."
  art_style: "Gothic dark fairy-tale animated film, stop-motion-like tactile miniatures, grotesque-cute character design, cinematic chiaroscuro, bioluminescent accents, 35mm film grain"
  format: "9:16 vertical, 10s"
  bgm: "(none)"

subject_profile:
  visual_lock:
    S1: >
      Small girl, porcelain-pale skin, hairline crack on left cheek, large grey glass eyes, ink-black blunt bob, frayed crimson hooded cape, bare feet.
  prop_lock:
    P1: "Iron birdcage lantern, pale-green bioluminescent moths inside."
  scene_lock:
    L2: "Crooked cottage interior, tall tarnished-silver oval mirror, single candle, drifting dust."

multi_shot_sequence:
  continuity_in: "Hard cut; inside L2, same night, P1 on floor glowing green, candle lit."
  shots:
    - id: 7
      time: "0-4s"
      type: "Medium, eye level, static, image-in-image"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) stands before mirror beside candle; reflection matches exactly. L2. Dim candle key, green P1 glow from floor.
      audio_prompt: "[Breathing] Slow breath. [SFX] Faint wick crackle."
    - id: 8
      time: "4-7s"
      type: "Close-up on mirror, eye level, slow push-in"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) reflection turns head toward real girl, presses palm to glass from inside. Real S1 motionless at frame edge.
      audio_prompt: "[SFX] Soft palm tap on glass."
    - id: 9
      time: "7-10s"
      type: "Medium close-up, eye level, static, fade to black"
      action_prompt: >
        S1 (porcelain girl, crimson hood, grey glass eyes) outside mirror, face half in shadow, smile slowly widening too far. Candle snuffs; green glow on jaw, then black.
      audio_prompt: "[Silence] Total silence, then candle snuff."
  continuity_out: "(final clip)"
```

### 🧩 Reference Image Prompts
```yaml
asset_refs:
  - id: S1
    use: "Character turnaround; attach to C1-C3"
    prompt: >
      Character turnaround sheet, front, side, back full-body views plus face close-up, plain white background, even soft studio light.
      Small girl, porcelain-pale skin, hairline crack on left cheek, large grey glass eyes, ink-black blunt bob, frayed crimson hooded cape, bare feet. Gothic dark fairy-tale stop-motion-like tactile miniature. Clean sheet without labels.
  - id: P1
    use: "Prop plate; attach to C1-C3"
    prompt: >
      Prop sheet, three-quarter hero view plus detail view, plain white background, even soft studio light.
      Iron birdcage lantern, pale-green bioluminescent moths inside. Gothic dark fairy-tale stop-motion-like tactile miniature. Clean sheet without labels.
  - id: L1
    use: "Scene plate; attach to C1-C2"
    prompt: >
      Wide empty establishing plate, no characters. Black thorn forest, twisted birches, knee-high fog, cold moonlight shafts. Gothic dark fairy-tale stop-motion-like tactile miniature set, cinematic chiaroscuro, 35mm film grain.
  - id: L2
    use: "Scene plate; attach to C3"
    prompt: >
      Wide empty establishing plate, no characters. Crooked cottage interior, tall tarnished-silver oval mirror, single candle, drifting dust. Gothic dark fairy-tale stop-motion-like tactile miniature set, cinematic chiaroscuro, 35mm film grain.
```

**Post-Production Notes:** title "The Moth Lantern" overlaid in post at 00:00–00:03; one score for the whole film (out-of-tune music box + low strings), music pulled from 00:27 to leave silence; C3 ends with a 1s fade to black; generate the S1 / P1 / L1 / L2 reference images first, then attach them to each Clip per `use`.
