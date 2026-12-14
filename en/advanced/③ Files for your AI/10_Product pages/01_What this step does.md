# Flow 10 | Make an e-commerce product page (product photo → 6 images → one full product page)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Advanced.


---

## 🎯 What this step does

1. You upload a product photo.
2. The **Product Page Designer** follows the skill `ecommerce-detail-page-six-images` to make **6 separate square (1:1) page images** (brand hero image, the customer's pain point, life after using it, core features, details and quality, reasons to buy).
3. The 6 images are joined from top to bottom into **one full, long product page image**.
4. It goes to you as a **draft** to check. Nothing is listed on any online store automatically.

You can also use these images directly when you **run ads in flow 12**.


---

## 🧩 Skills and roles used

- 🟦 **Study the product, make the 6 images**
  - Role: Product Page Designer
  - Skill: ecommerce-detail-page-six-images (already one of the 44 skills: batch 4, number 40)
- 🟦 **Join them into one full product page**
  - Role: Product Page Designer
  - Skill: Same as above (joining is done after the images are made)
- 🟦 **Log it in Data Town**
  - Role: Product Page Designer
  - Skill: town-register


---

## 🧰 Before you start

- Data Town from flow 8 is built; in flows 2 and 3 you created the "Product Page Designer" and bound its skills.
- An image tool is connected, for example **Atlas Cloud** (pay as you go), or Grok Bot's own image making. Without an image tool, this skill can only hand in the copy and layout notes for the 6 images.
- The image tool's key only goes on the official sign-in card or in the masked input box. Never paste it into the chat.
- Have 1–3 clear product photos ready (front, details, packaging), and the real product facts (name, specs, price, selling points). **Don't write benefits or certifications you can't back up.**


---

## ⭐ 10-1 Upload your product photo

In the Grok Bot chat box, click the paperclip to upload your product photo, then paste:

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_10-1-Upload-product-photo.txt`)

```
Product Page Designer, this is my product photo. Product name [name], specs [size / volume / material], price [amount], main selling points [1–3 points], target customers [who will buy it], style [online marketplace style / brand website style]. First use ecommerce-detail-page-six-images to study this product, and list the look you can see and the visual style you plan to use (main color, font feel, background), plus what each of the 6 images will say. Don't make any images yet. Wait for my confirmation.
```


### ✅ What you should see when done

- ☐ You got a product study: the look of the product, one shared visual style, and the topic and draft copy of each of the 6 images.
- ☐ No benefits, certifications or numbers you didn't give appear; anything unclear is marked for you to confirm.
- ☐ You can see this item on the Data Town dashboard (drafts: product page plan).


---

## ⭐ 10-2 Make 6 separate square (1:1) page images

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_10-2-Make-6-separate-square-page.txt`)

```
I've checked the plan [what to change]. Please use the image tool I connected (for example Atlas Cloud) to follow the skill and make 6 separate square (1:1) product page images, one at a time, not one collage. The product must look the same as in my photo, and the text on the images should be in [your language]. Before making the images, tell me roughly how much it will cost or how much credit it will use, and only start after I say OK.
```


### ✅ What you should see when done

- ☐ Before making the images, it told you the cost or credit, and only made them after you agreed.
- ☐ You got 6 separate square images in one style, and the product looks just like your photo.
- ☐ The text on the images has no typos and no garbled characters. If something is wrong, you can say "Remake image [N] and change [what]".
- ☐ You can see this item on the Data Town dashboard (drafts: links to the 6 product page images).


---

## ⭐ 10-3 Join them into one full product page automatically

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_10-3-Join-them-into-one-full.txt`)

```
I've checked the 6 images. Please join them from top to bottom in order, images 1 to 6, into one full, long product page image (same width, no gaps in between), and also keep the 6 single images. When it's done, give me the long image and the 6 single images together, with file names like [product name]-product-page-date.
```


### ✅ What you should see when done

- ☐ You got 1 full, long product page image, in the right order, with no misaligned joins.
- ☐ You also have the 6 single images, which you can upload to a store separately or use for ads.
- ☐ You can see this item on the Data Town dashboard (drafts: link to the full product page).


---

## ⭐ 10-4 It goes to you as a draft to check

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_10-4-It-goes-to-you-as.txt`)

```
Please log this product page as a draft and put it on the approval list, clearly noting: which product photo was used, the topics of the 6 images, and which text I still need to check. Don't list it on any store or publish it to any platform before I approve.
```


### ✅ What you should see when done

- ☐ The approval list has this product page draft, with the status "Waiting for approval".
- ☐ It hasn't been listed or published anywhere.
- ☐ You can see this item on the Data Town dashboard (pending_approvals + drafts).

All ticked → open `11_Ad data analysis`. Later, when you run ads in flow 12, you can pick these 6 images as your ad images.


---

## 🆘 If something goes wrong

- You only got text and no images: the image tool isn't connected yet. Go back to `00_Read me/03_Platform sign-up list.md` and connect Atlas Cloud (or another image tool).
- The product doesn't look right: upload a clearer photo and say "The product in image [N] must look the same as in this photo. Remake it."
- The long image won't join: use the 6 single images for now, and ask Grok Bot how to join them by hand with a free tool.
