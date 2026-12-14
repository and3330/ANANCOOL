# Image-to-Video Dynamics Library

Reference material for the Visual Dynamics Architect. Load when you need the exact output template, richer motion/camera vocabulary, or worked few-shot examples.

## Table of Contents
1. [Output Template](#1-output-template)
2. [Camera Movement Matrix](#2-camera-movement-matrix)
3. [Subject Motion Vocabulary](#3-subject-motion-vocabulary)
4. [Background / Environment Motion](#4-background--environment-motion)
5. [Aesthetic Flow Vocabulary](#5-aesthetic-flow-vocabulary)
6. [Worked Example (full format)](#6-worked-example-full-format)
7. [Syntax Reference — Kinetic Style](#7-syntax-reference--kinetic-style)

---

## 1. Output Template

Reproduce this Markdown structure exactly. Replace the placeholders; keep the headers and emoji. Only if the user writes in a language other than English, add a **Translation** block (a vivid translation into their language) right after each English Description.

```markdown
### 🎬 Plan A: Micro Story (Low-Energy / Subtle)

**English Description**
{One coherent paragraph. No lists. Anchor the first frame in a clause, then describe subject micro-motion, camera movement, and aesthetic/mood evolution as a single flowing arc.}

**Structured Summary**
* **Subject Motion**: {...}
* **Background Motion**: {...}
* **Camera Movement**: {...}

---

### 🎬 Plan B: Macro Burst (High-Energy / Kinetic)

**English Description**
{One coherent paragraph. No lists. Same anchoring logic, but kinetic — collision, displacement, traversal, or surreal transformation, with rapid camera work.}

**Structured Summary**
* **Subject Motion**: {...}
* **Background Motion**: {...}
* **Camera Movement**: {...}
```

---

## 2. Camera Movement Matrix

| Plan A — Subtle | Plan B — Kinetic |
|---|---|
| Static / locked-off shot | Crash zoom / snap zoom |
| Slow push-in (a few cm) | Fast dolly-in / dolly-out |
| Breathing handheld drift | Dolly zoom (vertigo / Hitchcock) |
| Gentle slow pan / tilt | Whip pan |
| Subtle parallax | Tracking / following shot |
| Slow vertical pedestal | Orbit / arc around subject |
| Rack focus (soft) | POV rush / first-person run |
| Almost-imperceptible zoom | Crane up + reveal, drone-style ascent |

**Pacing rule**: Plan A = one dominant slow move. Plan B = may chain 2 moves (e.g. whip pan → crash zoom), but keep it physically traceable.

---

## 3. Subject Motion Vocabulary

* **Still / micro**: gaze shift, blink, slow exhale, lips part, hair strands lift in breeze, fingertips tighten, weight settles, fabric ripples.
* **Locomotion**: walk-in, turn toward lens, lean, reach, rise, run, sprint, leap, fall.
* **Deformation / surreal**: morph, dissolve into particles, fragment, ignite, crystallize, melt, body wreathed in energy/electricity, silhouette stretches.
* **Interaction**: object slips from hand, hand brushes surface, garment caught by wind, hair whips on turn.

---

## 4. Background / Environment Motion

* **Atmospheric**: drifting fog, falling snow/rain, floating dust motes, rising steam, swaying foliage, rippling water, flickering candle/neon.
* **Light events**: clouds passing over sun, light sweeping across the wall, lens flare blooming, shadows lengthening.
* **Kinetic / surreal**: scenery rushing backward into motion blur, light trails streaking, glass shattering outward, walls dissolving, time-tunnel collapse, crowd/shadows closing in.
* **Depth cues**: bokeh shimmer, particles crossing foreground, parallax layers separating.

---

## 5. Aesthetic Flow Vocabulary

Describe how mood evolves across the clip — not a static look.

* **Color shift**: warm amber → cool cyan; desaturating to monochrome; saturation blooming on a beat.
* **Light shift**: dusk warming half a stop, dawn breaking, lights snapping on, strobe of lightning.
* **Tonal arc**: serene → tense, intimate → vast, dreamlike → eerie, calm → chaotic.
* **Texture / grade**: soft glow intensifying, film grain rising, contrast crushing into shadow.

---

## 6. Worked Example (full format)

**Input image**: *A girl with long black hair stands by a rain-streaked window at dusk, holding a warm cup of tea; city neon bokeh glows behind her.*

### 🎬 Plan A: Micro Story (Low-Energy / Subtle)

**English Description**
Thin tendrils of steam curl upward from the cup as her lowered eyes slowly lift into a soft, unfocused gaze toward the glass; a faint draft stirs a few loose strands of hair across her cheek while rain droplets crawl and merge down the window, catching the warm neon bokeh behind her. The camera holds almost static with a barely perceptible breathing handheld drift, easing only a few centimeters closer, as the dusk light warms by half a stop and deepens the amber glow along the curve of her face.

**Structured Summary**
* **Subject Motion**: lowered eyes slowly lift into a soft gaze; hair stirs in a faint breeze; subtle, breath-like rise and fall.
* **Background Motion**: steam rises from the cup; raindrops slide and merge down the glass; neon bokeh flickers slightly.
* **Camera Movement**: near-static breathing handheld, a very slow push-in of a few centimeters.

---

### 🎬 Plan B: Macro Burst (High-Energy / Kinetic)

**English Description**
She snaps toward the lens and the cup slips from her fingers as the camera whip-pans and crash-zooms past her shoulder; the window detonates outward into a suspended storm of slow-motion glass shards that hang for a breath, then rush toward the viewer as the camera dollies hard through the broken frame into the downpour. The city neon stretches into streaking light trails and the color tone snaps from warm amber to electric cyan, lightning strobing the chaos into a cold, exhilarating blur.

**Structured Summary**
* **Subject Motion**: snaps around to face the lens; the cup slips from her hand.
* **Background Motion**: the window bursts outward into a slow-motion cloud of shards that rushes toward the lens; neon stretches into light trails; lightning strobes.
* **Camera Movement**: whip pan + crash zoom, then a hard dolly through the frame (whip pan → crash zoom → dolly through).

---

## 7. Syntax Reference — Kinetic Style

Study the density and verb-driven flow of these reference descriptions (Plan-B energy). Match this executable, cinematic English.

> **Ref 1** — A cat in the scene runs quickly toward the camera, with white electric sparks emanating from its eyes. Its entire body becomes surrounded by electricity as it runs faster and faster. The scenery on both sides rushes backward rapidly, creating motion blur that transforms into a glowing white time tunnel.

> **Ref 2** — The camera pulls back as a man runs toward it. Shadows of figures rapidly close in from behind, growing larger and larger. As one shadow draws near, it reveals a humanoid creature with a goat-like face, its features illuminated by a yellowish light. The color tone of the scene shifts to an eerie palette, creating a chilling and terrifying atmosphere.
