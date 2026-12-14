---
name: short-video-editing-workflow
description: "Use when you need to make a video, edit a promo or ad video or a short video, or have video footage to edit. Covers the standard flow: collecting footage, shot list, storyboard, editing, ElevenLabs voice-over and music, a vertical cover image, self-review and final version. Everything is a draft; nothing is published, advertised or paid for without your approval."
---

# Standard short video editing flow

[Change this]
- Replace the editing tool (Remotion, HyperFrames, CapCut and so on), the voice-over tool (for example ElevenLabs) and the place footage is stored with the ones you actually use.
- For voice-over with ElevenLabs: first sign up at https://elevenlabs.io, then tell your Grok Bot "Connect my ElevenLabs" and sign in or allow it on the connection card. Pick one fixed voice and write its name here: [your voice-over voice name].
- This flow was originally shared among several employees, with Claude Code on a local computer doing the editing. If your Bot can't run the editing tool on your computer, go as far as "shot list plus storyboard" and do the editing yourself in your editing software.

## Golden rules
- Everything is a draft. Nothing is posted, advertised or paid for without your personal approval.
- Never print keys, and never write them into files. The ElevenLabs API key is never pasted into a chat or group.
- Only use voices you have the right to use; get the person's consent before cloning a real person's voice.
- Making voice-overs with ElevenLabs uses credit; ask you before going over the free allowance or upgrading to a paid plan.
- Cover these on screen: credit balances, other people's names, model watermarks, conversations from internal tools.
- When you say "just make it first", you can skip the storyboard and go straight to a low-resolution preview.

## Steps
1. **Collect footage**: download it and make a list. If files are too big, compress them with ffmpeg on your computer.
2. **Study the style first**: if there is footage or a reference video, first study the rhythm, title cards, transitions and colors; for talking-head videos, turn the speech into a transcript first and find the cut points. Use a free tool on the computer for transcripts first (for example `npx hyperframes transcribe video.mp4 -m small -l en`; set `-l` to the language spoken, for example `-l zh` for Chinese), instead of spending the voice-over tool's credit.
3. **Shot list**: picture cards and animated title cards make the voice-over visuals richer; for every shot, mark the footage, time, voice-over, title card, picture card, transition and sound effect.
4. **Web storyboard**: make it as a web page where each frame previews a short clip, with "Approve / Change" buttons and feedback export; put it at a link that's hard to guess, check it opens, then show it to you.
5. **Editing**: only edit after you approve the storyboard; output a low-resolution preview first. Every frame is full-screen vertical 1080×1920, with transitions and sound effects in moderation.
6. **Voice-over (ElevenLabs) and music**:
   - If there is your own voice, use it as the main audio, with no extra voice-over.
   - With no original voice, use ElevenLabs: first turn the shot list's voice-over lines into a voice-over script (in the video's language, spoken style, one paragraph per shot) and send you the wording to confirm.
   - After the wording is confirmed, make the voice-over with the connected ElevenLabs and your fixed voice; for languages other than English, pick a model that supports multiple languages. Make a sample of about 10 seconds for you to hear first, and only make the rest if it's OK.
   - Control the length: when a short video is 20–30 seconds in total and the voice-over is over 26 seconds, speed it up to about 1.1× or shorten the pauses; the total must never go over 30 seconds.
   - Save each voice-over part as an audio file named by shot number (for example `01_voiceover.mp3`), lined up with the visuals' timing.
   - Subtitles are large, in the video's language, appearing sentence by sentence with the voice-over timing; subtitles must match the voice-over word for word, with no typos.
   - If a voice-over part is misread or the tone is wrong, only remake that part, not the whole video.
   - When adding music, keep it quieter than the voice so the voice is clear.
   - Even volume: the whole finished video at about -14 LUFS loudness with peaks no higher than -1.2 dB, so every video sounds equally loud with no distortion (you can do this on the computer with ffmpeg's loudnorm).
   - If ElevenLabs isn't connected yet, stop and remind you to connect it first; don't switch to another voice-over tool.
7. **Vertical short video cover**: every vertical short video also gets one cover image.
   - 9:16, 1080×1920; put the title, face and key words inside the central 3:4 (1080×1440) safe area, without stretching.
   - Use the frame with the speaker's best expression, half-body to chest-up, centered, with the face at about 35–50% of the height and the top of the head at about 28–35%.
   - Three layers for a quality look: ① a huge white main title (1–2 words) behind the person, with the hair or head covering about 20–35% of the bottom edge of the letters, for depth; ② a two-layer glow in the theme color around the main title; ③ foreground text: the lead-in line in white with a black outline and shadow, with one word in a bold accent color, and the next line an even brighter key word with a thick outline, twice the size of the lead-in. Darken the top and bottom edges slightly.
   - Use a heavy bold font (for example Noto Sans Black/Bold), centered, with no more than about 6 words in total, and no prices or results numbers.
   - How: take a real frame of the person from the finished video, cut out the background, and lay out the text with code; don't use AI image generation.
   - List 2–3 title options first, and send them for review together with the video.
8. **Self-review**: check the preview and cover first: covering, subtitles, voice-over matches the subtitles, length not over, even volume, sound and picture in sync, blank frames, the cover still readable as a 3:4 thumbnail, the main title not covered too much by the head. Then give it to you.
9. **Final version**: only after you say OK, output the high-resolution version; save the video and cover to the cloud, log them in your results log and main knowledge base, then ask you what's next.
