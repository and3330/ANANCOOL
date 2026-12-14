# Flow 9 | Make videos (outline → storyboard → review → edit → final video)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).
Install commands follow the official HyperFrames and Remotion READMEs and docs (checked 2026-11-26).


---

## 🎯 What this step does

Your short video team makes the first draft of a short video. It goes in this order, and every stage needs your nod before it moves on:

1. **Title and outline**: the Short Video Script Writer first gives you a title and an outline, and you confirm them.
2. **Storyboard**: after you confirm, the Storyboard Director makes a storyboard that clearly says each character's emotion and what happens in each shot. The skills you installed can make the storyboard more detailed.
3. **Generate visuals or not**: only when AI-generated visuals are needed, the Motion Prompt Engineer writes prompts. If not, the storyboard goes straight to you for review.
4. **You review**: you look at the storyboard (and any generated visuals), and editing only starts after you say "Approved".
5. **Editing**: voice-over (ElevenLabs or your own voice), then HyperFrames or Remotion on your own computer puts the visuals, subtitles and voice-over together into an MP4.
6. **The final video goes to you**: it is only used for posting after you say "OK".


---

## ⭐ Video team: who does what

- **Short Video Script Writer**: writes the title and outline, and after you confirm, the full talking-head script.
- **Storyboard Director**: makes the storyboard, with each character's emotion and what happens in each shot (visuals, action, subtitles, voice-over, seconds).
- **Motion Prompt Engineer**: only steps in when AI-generated visuals are needed, and turns the storyboard into video generation prompts.
- **Short video team**: voice-over and editing only start after you approve.


---

## 🧩 Skills and roles used

- 🟦 **Script**
  - Role: Short Video Script Writer
  - Skill: short-video-script, prompt-master-short-video, character-bible-generator
- 🟦 **Storyboard (character emotions, what happens in each shot)**
  - Role: Storyboard Director
  - Skill: shot-script-director, character-bible-generator, ai-short-drama-director (optional, for a more detailed storyboard)
- 🟦 **Voice-over + editing flow**
  - Role: Short video team (4 people)
  - Skill: short-video-editing-workflow
- 🟦 **AI video prompts (only when visuals are generated)**
  - Role: Motion Prompt Engineer
  - Skill: prompt-master-text-to-video, prompt-master-image-to-video, prompt-master-video-continuity


---

## ⭐ 9-1 Install the tools on your own computer (only once)

⚠️ **These tools are installed on your own computer**, not inside Grok Bot. Here's how: paste the prompt below to Grok Bot. It tells you step by step what to paste into the "terminal" (Mac: Terminal; Windows: PowerShell). You copy the result on screen and paste it back, and it tells you the next step.


### 🧰 What both tools need

- 🟦 **Node.js **22 or newer****
  - Who needs it: HyperFrames (its README says Node.js 22+); Remotion also needs Node.js
  - Notes: Download and install the LTS version from https://nodejs.org
- 🟦 **FFmpeg**
  - Who needs it: HyperFrames (its README says FFmpeg is needed)
  - Notes: How to install depends on your operating system

**Paste to Grok Bot:**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_Paste-to-Grok-Bot.txt`)

```
I want to install HyperFrames and Remotion on my own computer to make videos. My computer is a [Mac / Windows]. Please teach me step by step: first check whether I have Node.js 22 or newer and FFmpeg, and if not, teach me how to install them. Each step, give me only one command to paste into the terminal. I'll paste the result back, then you give me the next step. Never ask me to paste any password or key.
```


### ⭐ HyperFrames (open source from HeyGen, Apache 2.0 license)

- Link: https://github.com/heygen-com/hyperframes
- Commands from the official README:

```
npx hyperframes init my-video
cd my-video
npx hyperframes preview
npx hyperframes render
```

  `preview` shows a live preview in your browser, and `render` outputs an MP4.

- Don't want to type commands: there is also a free official **HyperFrames Studio app** (Mac / Windows / Linux). Log in with a free HeyGen account; Studio Pro is US$25 a month (not needed). The official site also says you can connect the "HyperFrames by HeyGen" connector (beta) in AI chats such as Grok.


### ⭐ Remotion (makes videos with React code)

- Link: https://github.com/remotion-dev/remotion
- Commands from the official docs:

```
npx create-video@latest --yes --blank my-video
cd my-video
npm run dev
```

  If it's your first time and you have no coding experience, the official docs suggest the Hello World template: `npx create-video@latest --hello-world`. `npm run dev` opens Remotion Studio for previewing.

- 🔶 **Commercial license reminder**: Remotion is not completely free. Its official LICENSE says: individuals, **for-profit companies with 3 or fewer employees**, non-profits, and anyone still evaluating it can use the free license (including making videos for business). Beyond that you need a Company License (Remotion for Creators from US$25 per person per month; see the official site). If you're not sure, use HyperFrames (Apache 2.0) first.

**Paste to Grok Bot:**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Paste-to-Grok-Bot.txt`)

```
I've installed Node.js and FFmpeg. Please walk me through creating a HyperFrames project called my-video, run preview to check it previews, then render a 5-second test video. Again, give me one command at a time and I'll paste the result back.
```


### ✅ What you should see when done (installing)

- ☐ You can see this item on the Data Town dashboard (todos: "Video tools installed").
- ☐ In the terminal, `node -v` shows v22 or newer, and `ffmpeg -version` shows version information.
- ☐ HyperFrames: `npx hyperframes preview` opens a preview in your browser, and after `render` an MP4 appears in the folder.
- ☐ Remotion (optional): `npm run dev` opens Remotion Studio, and you can see the template video.


---

## ⭐ 9-2 ElevenLabs voice-over (or your own voice)

- Sign up: https://elevenlabs.io
- Cost (official site, checked 2026-11-26): Free US$0, 10,000 credits a month, **no commercial license**; Starter US$6 a month (with commercial license). For videos used in your business, decide for yourself whether to upgrade, or use your own voice instead. Your AI employees always ask you before any upgrade.
- Connect it to Grok Bot: say "Connect my ElevenLabs" and sign in on the official sign-in card. If it needs an API key, **only type it in the masked input box that Grok Bot pops up. Never paste it into the chat.**

**Paste to Grok Bot:**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Paste-to-Grok-Bot.txt`)

```
Connect my ElevenLabs.
```

**When it's connected:**

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_When-its-connected.txt`)

```
Please have the short video team use ElevenLabs to pick 3 voices that suit [my brand style], and make a 10-second sample of each for me to hear. Ask me before going over the free allowance or upgrading. Once I pick a voice, use that one for all voice-overs from now on.
```


### ✅ What you should see when done (voice-over)

- ☐ You can see this item on the Data Town dashboard (drafts: voice-over samples).
- ☐ Grok Bot can list the voices in your ElevenLabs account.
- ☐ You got 3 samples of about 10 seconds each, and picked 1 voice.
- ☐ No key was ever pasted into the chat, and ElevenLabs was not upgraded.


---

## ⭐ 9-3 Run the whole flow once (say these to the "General Manager")

**① Title and outline (let me confirm first)**

📋 **Copy all of this (part 5)** (also saved as `02_Prompts/05_Title-and-outline.txt`)

```
General Manager, please have the Short Video Script Writer plan a 20–30 second vertical short video about [one-sentence topic]. For now, only give me: 3 title options and one outline (how the opening grabs people, what the middle says, what the ending asks viewers to do). Don't write the full script yet. Wait for my confirmation.
```

**② Full script**

📋 **Copy all of this (part 6)** (also saved as `02_Prompts/06_Full-script.txt`)

```
I choose the title [title], and the outline is fine as it is (or: change the outline to…). Please have the Short Video Script Writer write it as a full talking-head script in my voice, and show me first.
```

**③ Storyboard (character emotions + what happens in each shot)**

📋 **Copy all of this (part 7)** (also saved as `02_Prompts/07_Storyboard.txt`)

```
The script is confirmed. Please have the Storyboard Director use shot-script-director to make a storyboard. For each shot, clearly write: seconds, visuals, character emotion, what happens in this shot (action / the point it makes), subtitles and voice-over. If there are characters, use character-bible-generator first to fix how they look so every shot matches. For more dramatic detail, use ai-short-drama-director. At the end, note which shots need AI-generated visuals, and which can use existing footage or text-only visuals.
```

**④ Only if visuals need generating (skip this if not)**

📋 **Copy all of this (part 8)** (also saved as `02_Prompts/08_Only-if-visuals-need-generating.txt`)

```
For the shots marked "needs AI generation" in the storyboard, please have the Motion Prompt Engineer use prompt-master-text-to-video (or prompt-master-image-to-video, prompt-master-video-continuity) to write video generation prompts, one per shot, matching the storyboard numbers. Only write the prompts. Before generating anything, tell me which tool you'll use and roughly what it costs, and only generate after I agree.
```

**⑤ Send it to me for review (edit only after approval)**

📋 **Copy all of this (part 9)** (also saved as `02_Prompts/09_Send-it-to-me-for-review.txt`)

```
Please put the storyboard (and any generated visuals) together for me to review: one line per shot, marking the places I need to look at. Only start voice-over and editing after I say "Approved". If I ask for changes, go back to the right stage and fix it.
```

**⑥ Voice-over**

📋 **Copy all of this (part 10)** (also saved as `02_Prompts/10_Voice-over.txt`)

```
Approved. Please turn the voice-over lines into a voice-over script and let me check the wording. Once confirmed, use ElevenLabs and the voice I picked to make the voice-over (if I want to use my own voice, I'll give you my recording). Give me a 10-second sample first, and only make the full version if it's OK.
```

**⑦ Edit it into a video**

📋 **Copy all of this (part 11)** (also saved as `02_Prompts/11_Edit-it-into-a-video.txt`)

```
The voice-over is good. Please follow the storyboard and use HyperFrames (or Remotion) to edit the visuals, subtitles and voice-over into a vertical MP4. Because the tool is on my computer, give me the files to put into the project and the commands to paste, step by step. I'll run them and paste the results back to you.
```

**⑧ Show me the final video**

📋 **Copy all of this (part 12)** (also saved as `02_Prompts/12_Show-me-the-final-video.txt`)

```
When the video is done, list: the video length, which voice was used, which footage, and what might need changing. Don't publish or schedule it yet. Wait until I say "OK".
```


### ✅ What you should see when done (the whole flow)

- ☐ You can see this item on the Data Town dashboard (tables: videos / drafts).
- ☐ You got the title and outline first, and only got the full script after you confirmed.
- ☐ Every shot in the storyboard has the character's emotion and "what happens in this shot". Editing only started after you approved.
- ☐ When visuals were generated, the Motion Prompt Engineer's prompts match the storyboard numbers. If none were needed, this stage was skipped.
- ☐ You got a 10-second sample and the full voice-over (or your own voice was used).
- ☐ Your computer has a 20–30 second vertical MP4, with subtitles and voice-over in sync.
- ☐ The video hasn't been published or scheduled yet. To post it, go back to flow 6 and use the posting flow.


---

## 🆘 If something goes wrong

- A command shows red error text: copy all of it, paste it to Grok Bot and say "This command failed. Please take a look."
- Your computer can't install programs: use the HyperFrames Studio app or the browser version instead.
- ElevenLabs isn't connected yet: your AI employee stops and reminds you to connect it first. It won't switch to another voice-over tool.
