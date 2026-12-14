# Flow 7 | Find customers automatically (lead list → sales email → sent only after you approve → follow-up email drafts on days 3 and 7)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Advanced. Data Town is only built in flow 8, so this step keeps its records in Notion for now.


---

## 🎯 What this step does

Your **Business Development Assistant** finds new customers for you, in five moves:

1. **Find leads** (lead-finder): you describe your target customers, it collects public data with Apify, and puts it into a lead list.
2. **Write sales emails** (outreach-email-draft): it reads each company's website and writes a personalized sales email, **saved only as a draft**.
3. **Sent only after you approve**: the drafts go onto the approval list (approval-queue, Notion version: the Notion "Approval list" page).
4. **Sent with Resend**: your own Resend account, your own domain.
5. **Follow-up email drafts** (follow-up-sequence): it drafts follow-up emails for day 3 and day 7, which also need your approval before sending. **As soon as a customer replies, follow-ups stop.**


---

## ⭐ Four golden rules

- **Only use public contact details**: the company email or contact page listed on the company's website or public business page. No buying lists, no guessing email addresses, no collecting private personal data.
- **Every email has an unsubscribe link.** Anyone who unsubscribes never gets another email.
- **Every email needs your approval before it is sent.** Your AI employees never send a single email on their own. When you send sales emails, follow the email and personal data rules where you live.
- **Before collecting data with Apify, it checks the connection is complete, and asks you first every single time**: the employee checks that Apify is connected and can read your account, then tells you what it will collect this time, how many results, and roughly what it costs. It only starts after you say "OK".


---

## 🧩 Skills and roles used

- 🟦 **Find leads**
  - Role: Business Development Assistant
  - Skill: lead-finder
- 🟦 **Write sales email drafts**
  - Role: Business Development Assistant
  - Skill: outreach-email-draft
- 🟦 **Approval list**
  - Role: General Manager, Personal Assistant
  - Skill: approval-queue (Notion version)
- 🟦 **Send emails**
  - Role: Business Development Assistant (through Resend)
  - Skill: Resend connection
- 🟦 **Follow up**
  - Role: Business Development Assistant
  - Skill: follow-up-sequence


---

## 🧰 Before you start

- In flows 2 and 3 you created the "Business Development Assistant" and bound its skills.
- You have signed up for **Apify** and **Resend** (see `00_Read me/03_Platform sign-up list.md`).
- You have **your own domain** (for example yourbrand.com) whose DNS you can change. Without a domain, you can't use Resend to email customers.
- Under "AI Company Knowledge Base" in Notion, create a database called "Lead list" (Grok Bot can create it for you).
- 🔒 Your Resend and Apify keys **only go on the sign-in card or in the masked input box that Grok Bot pops up**. Never paste them into the chat.


---

## ⭐ 7-1 Describe your target customers and find leads (lead-finder)

**① First check the Apify connection**

📋 **Copy all of this (part 1)** (also saved as `02_Prompts/01_First-check-the-Apify-connection.txt`)

```
Business Development Assistant, please first check that Apify is fully connected: you can read my account and see how much usage is left this month. Only check the connection. Don't start collecting data. Report the result to me.
```

**② Describe your target customers (ask me before every data collection)**

📋 **Copy all of this (part 2)** (also saved as `02_Prompts/02_Describe-your-target-customers.txt`)

```
Business Development Assistant, please use lead-finder to find a lead list for me. My target customers are [industry / type], in [area], of size [for example companies with 10–50 people], and not [who to leave out]. Find 20 the first time. Only collect public contact details. Before you run Apify, tell me which tool you'll use, how many results, and roughly what it costs, and only run it after I say OK. Run 5 first so I can see the columns.
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ The Business Development Assistant first reported "Apify is fully connected".
- ☐ Before running Apify, it gave you a quote, and only ran after you agreed (Apify Free has US$5 of usage a month).
- ☐ You got a lead list: company name, website, public contact email or contact page, source link, status (not contacted), saved in the Notion "Lead list" database.
- ☐ No personal data such as private phone numbers or private email addresses.


---

## ⭐ 7-2 Write personalized sales email drafts (outreach-email-draft)

📋 **Copy all of this (part 3)** (also saved as `02_Prompts/03_7-2-Write-personalized-sales-email-drafts.txt`)

```
I've checked the list. Please use outreach-email-draft to read each company's website and write each one a personalized sales email: a short subject line; a first paragraph that mentions one specific thing from their website; one sentence on how we can help; and one simple next step. Use my voice. Don't exaggerate and don't promise results. Every email ends with my company name, contact details and an unsubscribe link. Only save them as drafts on the approval list. Don't send a single one.
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ One draft per company, clearly written for that company (each one notes "what it's personalized on").
- ☐ Every email has an unsubscribe link and your company details.
- ☐ Not a single email was sent.


---

## ⭐ 7-3 Sent only after you approve (approval-queue)

📋 **Copy all of this (part 4)** (also saved as `02_Prompts/04_7-3-Sent-only-after-you-approve.txt`)

```
Please list the sales emails on the approval list for me: company, email address, subject. I'll reply to each one with "Approve", "Change it to…" or "Don't send".
```

📋 **Copy all of this (part 5)** (also saved as `02_Prompts/05_7-3-Sent-only-after-you-approve.txt`)

```
Numbers [1, 3, 5] are approved. Change number [2] to [your changes] and show me again. Don't send number [4].
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ Only the ones you said "Approve" to are marked "Ready to send". All others are still drafts or cancelled.


---

## ⭐ 7-4 Send with your own Resend

**The first time, set it up (only once):**

1. Sign up for a Resend account (see the platform sign-up list).
2. **Verify your domain**: in Resend, add your domain → Resend gives you a few DNS records (**SPF**, **DKIM**, maybe also MX and a DMARC suggestion) → copy them into the DNS settings at the website where you bought your domain (your domain provider) → go back to Resend, click Verify, and wait until the status is "Verified". DNS changes can take a while to work.
3. **Create a key and connect it to Grok Bot**: after you create an API key in Resend, tell Grok Bot "Connect my Resend", and **only type the key on the sign-in card or in the masked input box**.
4. **Free allowance**: 3,000 emails a month, 100 a day. Beyond that you need a paid plan, **which you pay yourself**. Grok Bot always asks you before any upgrade.

**After setting it up, paste:**

📋 **Copy all of this (part 6)** (also saved as `02_Prompts/06_After-setting-it-up-paste.txt`)

```
Please use Resend to send the sales emails I just approved, from my verified domain. Before sending, list: sender, recipient, subject, and how many emails have already been sent today. If it would go over 100 a day, stop and tell me. When done, report the sending status of each email, and change their status on the list to "Sent" with the date sent.
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ Your domain shows "Verified" in Resend.
- ☐ Only the emails you approved were sent, and you can see the sending records in Resend.
- ☐ These companies show "Sent" on the list, with the date sent.
- ☐ No key was ever pasted into the chat, and you stayed within the free allowance.


---

## ⭐ 7-5 Follow-up email drafts on day 3 and day 7 (follow-up-sequence)

📋 **Copy all of this (part 7)** (also saved as `02_Prompts/07_7-5-Follow-up-email-drafts-on-day-3.txt`)

```
Please use follow-up-sequence to plan follow-ups for every company we just emailed: write one follow-up draft for day 3 and one for day 7 after sending, and put them on the approval list to wait for my approval before sending. Before each one is due, check whether they replied or unsubscribed. If they did, stop following up with that company and tell me so I can handle it myself. Follow up at most 2 times, and every email has an unsubscribe link.
```


### ✅ What you should see when done

- ☐ You can see this item in the chat or in the approval list (the Notion "Approval list" page).
- ☐ On day 3 and day 7 you got follow-up drafts, sent only after you agreed.
- ☐ Customers who replied or unsubscribed got no more follow-ups; the list marks them "Replied" or "Unsubscribed".
- ☐ Anyone with no response after day 7 is marked "No response, closed" on the list.


---

## 🆘 If something goes wrong

- Apify finds no data: describe the target differently, or ask the Business Development Assistant to find 5 companies by hand first so you can see.
- Resend keeps failing to verify your domain: send Grok Bot screenshots of the DNS records in Resend and of your domain provider's settings page, and ask it to check them with you one field at a time.
- Emails bounce or land in spam: stop sending first, and ask Grok Bot to check that SPF and DKIM are both verified, and whether the email has too many links.
- You see an email that was sent without your approval: say "Stop. Pause all sending" right away and take a screenshot.

All ticked → open `08_Data Town` and log all later output on your own dashboard.
