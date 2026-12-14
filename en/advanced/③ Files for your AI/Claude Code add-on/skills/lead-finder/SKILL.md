---
name: lead-finder
description: "Finds a list of potential customers. Use when the boss says \"find me customers\", \"find leads\" or \"I want to reach [some kind of] customer\". First asks clearly who the target customers are, then uses Apify to collect public data (company websites, public business listings) and puts it into a lead list for the boss to check. Only collects public contact details; never sends emails or contacts anyone."
---

> v1.3 (2026-11-26)

# Find a lead list (lead-finder)

## When to use
- The boss wants to reach new customers and needs a list of potential customers.
- The Business Development Assistant is given a "find leads" job.

## Golden rules
1. **Only use public contact details**: the company email or contact form publicly listed on the company website or a public business page. No buying lists, no guessing email addresses, no collecting private personal data (private phone numbers, private email addresses, social media private messages).
2. **Check the Apify connection first**: before every collection, check that Apify is fully connected (it can read the account and the usage left this month); if not, stop and ask the boss to connect it following the platform sign-up list.
3. Before every Apify run, tell the boss: which Actor, how many results, and the estimated cost (Apify Free has US$5 of usage a month and stops when used up); only run it after the boss says "OK".
4. Never make things up: leave fields you couldn't collect empty; don't invent them.
5. Only make the list. Never send emails or contact anyone.

## Flow
1. **Ask clearly who the target customers are** (all at once): industry / type, area, company size, who to leave out, how many (10–20 suggested the first time).
2. **Choose the data source and give a quote**: for example map business listings, industry directories, company websites in search results. List the Actor name, number of results and estimated cost, and wait for the boss's approval.
3. **Small test run**: run 5 first, so the boss can check the columns are right.
4. **Run it for real and build the lead list**, with these columns:
   Company name | Website | Industry | Area | Public contact email or contact page | Source link | Date collected | Notes | Status (not contacted)
5. **Clean up**: remove duplicates, remove those with no public contact details, and remove those the boss said to leave out.
6. **Store it**: Basic stores it in the Notion "Lead list" database; Advanced also logs it in Data Town with town-register.
7. **Report**: the total number, how many were removed and why, and how much Apify usage was spent.

## What to hand in
- One lead list (Notion link), with a source link for every entry.
- A one-sentence summary: "Found N, M can be emailed, used about US$X of Apify".
