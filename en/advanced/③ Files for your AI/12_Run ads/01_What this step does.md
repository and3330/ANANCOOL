# Flow 12 | Run ads through Grok Bot

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01).


---

## 🎯 What this step does

Grok Bot gets access to read your Meta ad account, and then the "Ads Specialist" runs ads for you with a fixed ad flow:
**asks what you want to advertise → makes 3 images → gives you ad copy → puts it into Meta Ads Manager (always paused first)**.
Money only starts being spent after you approve the budget yourself.


---

## 🧩 Skills and roles used

- 🟦 **The ad flow, building ads (paused), daily reports**
  - Role: Ads Specialist
  - Skill: zernio-ads-launch
- 🟦 **Ad image prompts, making images**
  - Role: Graphic Designer
  - Skill: product-visual-architect (images use the image tool you connected)
- 🟦 **Ad copy**
  - Role: [Platform] Writer
  - Skill: marketing-copy-style
- 🟦 **Budget approval**
  - Role: General Manager, Personal Assistant
  - Skill: approval-queue
- 🟦 **Provides the ad strategy**
  - Role: Product Marketing Analysis Manager
  - Skill: (see flow 11)


---

## 🧰 Before you start

- Flow 6 is ticked (your Facebook Page is connected to Zernio); Data Town from flow 8 is built.
- Flow 11 is ticked: you have the **ad strategy** from the "Product Marketing Analysis Manager", and this step follows it.
- You have a **Meta ad account** (create it at https://business.facebook.com). You set up the payment method in Meta yourself; AI employees will never add a card or pay for you.
- ⚠️ Ads cost money as soon as they go live. In this step, every ad is created "paused" first, and only starts after you say "Turn it on".


---

## ⭐ 12-1 Connect your Meta ad account in Grok Bot

There are two ways to connect. Use whichever one your account has:

- **Through Zernio (recommended)**: connect your Meta ad account in Zernio (it uses 1 Zernio account slot; the first 2 are free, from the 3rd it's US$6 a month). Grok Bot reads the ad account through Zernio.
- **Through a Meta connector**: if your Grok Bot connector list has a Meta / Facebook ads connector, say "Connect my Meta ads" and sign in on the official sign-in card.

**Paste to Grok Bot:**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_Paste-to-Grok-Bot.txt`)

```
I want you to be able to read my Meta ad account. First check: can you see my Meta ad account through Zernio? If not, tell me whether to allow it in Zernio or with which connector, and walk me through it step by step. Never ask me to paste a password or key.
```

**When it's connected:**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_When-its-connected.txt`)

```
Please list the names of the Meta ad accounts you can read, how many ad campaigns each has right now, and the status of each. Read only. Don't change anything.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (tables: ads / pending_approvals, status "Paused" or "Waiting for approval").
- ☐ Grok Bot can tell you your ad account name and how many ad campaigns it has (a new account can have 0).
- ☐ No ads were created or changed, and no password or key was pasted.


---

## ⭐ 12-2 Set up the image flow (for ad images)

Use the image tool you connected from the platform sign-up list (for example **Atlas Cloud**, pay as you go; or Grok Bot's own image making).

**Paste to Grok Bot:**

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_Paste-to-Grok-Bot.txt`)

```
Please have the Graphic Designer use product-visual-architect to set a fixed style for my ad images: brand colors [colors], style [for example clean and bright], and sizes 1:1 and 4:5, which Meta ads use most. First write a prompt template for me to see. After I confirm, make 1 test image with the image tool I connected. If making images costs money or uses credit, tell me roughly how much before making it.
```

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_Paste-to-Grok-Bot.txt`)

```
💡 The 6 product page images (1:1) from flow 10 can also be used directly as ad images. No need to make new ones.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (drafts: ad image style template and test image).
- ☐ You got an ad image prompt template (brand colors, style, sizes).
- ☐ The 1 test image matches your brand style, and before making it you were told the cost or credit.


---

## ⭐ 12-3 Run the ad flow (say these to the "Ads Specialist")

**Start with one sentence:**

📋 **Copy all of this (part 5)** (also saved as `02_Prompts/05_Start-with-one-sentence.txt`)

```
I want to run ads. Please follow the ad flow, and use the flow 11 ad strategy for the audience, budget and message.
```

Next, the specialist goes through these 4 steps, waiting for your reply at each one:

**① First it asks what you want to advertise** (answer honestly)

> 💡 I want to promote [product / service]. The goal is [more messages / more clicks / more people seeing it], the audience is [area, age, interests], the daily budget limit is [amount], running for [number of] days.

**② Make 3 images**

📋 **Copy all of this (part 6)** (also saved as `02_Prompts/06_Make-3-images.txt`)

```
OK, please follow my ad image style and make 3 ad images from different angles for me to choose from.
```

(If you already have the product page images from flow 10, you can say this instead:)

> 💡 Please pick the 3 images from my 6 flow 10 product page images that work best as ads, for me to choose from. Crop them to 4:5 if needed.

**③ Give ad copy**

📋 **Copy all of this (part 7)** (also saved as `02_Prompts/07_Give-ad-copy.txt`)

```
I choose image [1 / 2 / 3]. Please give me 3 versions of ad copy (main text, headline, call-to-action button), in my voice. Don't exaggerate and don't promise results.
```

**④ Put it into Ads Manager (paused first)**

📋 **Copy all of this (part 8)** (also saved as `02_Prompts/08_Put-it-into-Ads-Manager.txt`)

```
I choose copy version [N]. Please put this image and copy into Meta Ads Manager: first do a "validate only" test run, and if there are no problems, create it for real, with the status always set to "Paused". When it's created, report: goal, audience, daily budget, number of days, estimated total spend, and read it back to confirm it is paused.
```

**It only starts after you approve:**

📋 **Copy all of this (part 9)** (also saved as `02_Prompts/09_It-only-starts-after-you-approve.txt`)

```
I approve: daily budget [amount], running for [number of] days. Please turn it on. From now on, report the spend and results every day, and pause it immediately if it goes over the limit.
```


### ✅ What you should see when done

- ☐ You can see this item on the Data Town dashboard (tables: ads / pending_approvals, status "Paused" or "Waiting for approval").
- ☐ The specialist asked clearly what you wanted to advertise first, and didn't guess.
- ☐ You got 3 ad images and 3 versions of copy, and picked 1 of each.
- ☐ This ad shows up in Meta Ads Manager with the status "**Paused**" and 0 spent.
- ☐ Before you said "Turn it on", the ad spent nothing; after it started, you get a spend and results report every day.


---

## 🆘 If something goes wrong

- Can't read the ad account: go back to 12-1 and check that your Meta ad account is connected in Zernio.
- Meta asks you to add a payment method before creating ads: set it up yourself in Meta Ads Manager, or stop at this step for now.
- The ad was rejected: have the specialist read out the reason, change the image or copy and send it again, still paused first.
- You see any ad spending money without your approval: **say "Stop" right away and have the specialist pause all ads**, and keep a screenshot.

All ticked → congratulations, you've finished all 12 steps of the Advanced pack!
