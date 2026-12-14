# Flow 5 | Make images: let your AI employees make post images (Atlas Cloud)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Advanced. Atlas Cloud prices always follow its official price list.


---

## 🎯 What this step does

Your employees use **your own Atlas Cloud account** and pick the **cheapest image model that is good enough** to make draft images for your social posts. In flow 6 you use these images in your posts.

- Before every image, the employee tells you: which model, how many images, and roughly what it will cost. **It only makes them after you say OK.**
- For "knowledge cards" (text-heavy carousel slides), it uses the HTML layout in social-knowledge-carousel instead, so there's no image cost.


---

## 🧩 Skills and roles used

- 🟦 **Decide what the image should say**
  - Role: Idea Finder, [Platform] Writer
  - Skill: social-knowledge-carousel, marketing-copy-style
- 🟦 **Make the image with Atlas Cloud**
  - Role: Idea Finder, [Platform] Writer
  - Skill: atlas-post-image
- 🟦 **Approval list**
  - Role: General Manager, Personal Assistant
  - Skill: approval-queue (Notion "Approval list" page)


---

## 🧰 Before you start

- Everything in flow 4 is ticked.
- You have **signed up for Atlas Cloud yourself** (see `00_Read me/03_Platform sign-up list.md`). Whether to add credit, and how much, is your decision. Read how the site charges first.
- 🔒 Your Atlas Cloud key **only goes on the sign-in card or in the masked input box that Grok Bot pops up**. Never paste it into the chat.


---

## ⭐ 5-1 Connect Atlas Cloud

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_5-1-Connect-Atlas-Cloud.txt`)

```
Connect my Atlas Cloud
```


### ✅ What you should see when done

- ☐ A sign-in card or masked input box popped up, and you finished connecting there. No key appeared in the chat.
- ☐ Ask Grok Bot "Is Atlas Cloud connected?" and it says yes.


---

## ⭐ 5-2 Find the cheapest image model that is good enough

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_5-2-Cheapest-model.txt`)

```
Please use atlas-post-image to list the models on Atlas Cloud that can make still images, with the price per image shown on the official site. Sort them from cheapest to most expensive, and recommend the cheapest one whose quality is good enough for social posts. If you can't find a price, write "not listed on the official site". Don't guess. Don't make any images and don't add credit in this step.
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ You got a model comparison table: model name, official price (or "not listed on the official site"), and what it's good for, with one recommendation.
- ☐ No images were made and no money was spent.


---

## ⭐ 5-3 Make your first post image (price first)

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_5-3-First-post-image.txt`)

```
Use the model you recommended to make one image for a [Facebook / Instagram / Threads] post. The topic is [one-sentence topic], the style is [my brand colors and mood], and the size is [1:1 / 4:5]. Keep text off the image. First tell me how much this will cost, and only make it after I say OK. Make just 1 image for me to see first.
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ Before making the image, it gave you a quote: model, number of images, size and estimated cost. It made it only after you agreed.
- ☐ You got 1 draft image, with the model, the prompt and the actual cost.
- ☐ The image has no real person's face, no celebrity and no one else's logo.


---

## ⭐ 5-4 Pick an image and save it

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_5-4-Pick-an-image-and-save.txt`)

```
This one is good (or: change it to [your changes] and make another). Once it's final, please save it to the approval list and label it "for posting in flow 6".
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page), labeled "for posting".
- ☐ The total spent in this step is not more than the amount you agreed to.


---

## 🆘 If something goes wrong

- Can't find the Atlas Cloud connector: send Grok Bot a screenshot and ask it to explain another way to connect. Don't paste your key into the chat.
- The text on the image is wrong: ask the employee to remove the text and put it in the post caption instead, or use the HTML layout in social-knowledge-carousel.
- It costs more than you expected: say "Stop, don't make any more for now", and ask the employee to use a cheaper model or a smaller size.

All ticked → open `06_Post and reply` and use this image for your first post.
