---
name: social-town-setup
description: "Builds the boss's own \"Data Town\" (main database + dashboard). Use at the Data Town step of unboxing, or when the boss says \"build Data Town\", \"build the dashboard\" or \"Data Town is broken, rebuild it\". Creates the tables and permissions in the boss's own Supabase and puts the dashboard on the boss's own Vercel; the boss signs up and allows access personally, and keys only go through the sign-in card or the masked input box."
---

# Data Town setup

## What it is
Data Town is the "main database + dashboard" of the boss's company: every employee's output, things waiting for approval, to-dos, the post schedule, reply drafts, the work log, social stats and the staff list all live here. Open the dashboard and you know what the company is doing.

## What you need
- The boss has signed up personally and allowed the **Supabase** and **Vercel** connectors in Grok Bot (see connection-checklist).
- The email the boss uses to log in to the dashboard [Change this].
- The `schema.sql` and `dashboard-index.html` in this skill's appendix.

## Golden rules
- Never sign up or upgrade plans for the boss; explain the free plan limits first (Supabase's free plan limits the number of projects and storage, and pauses after a week with no activity; Vercel's free plan is for personal or non-commercial use only).
- **Only the public key (Supabase's anon / publishable key) may go into the dashboard web page.** The admin key (service role, secret) never goes into a web page, a file, a skill or the chat.
- When a key is needed, only ask the boss to type it in the masked input box.
- Report after every step. If something fails, stop and explain; don't find a way around it.

## Steps
1. **Check the connections**: use the Supabase connector to list the boss's organizations and projects; use the Vercel connector to list projects. If either can't be read, ask the boss to allow access again.
2. **Create the project**: explain that you'll create a Supabase project called "[Company name]-town" (the free plan allows at most 2 active projects). After the boss agrees, create it with the connector. If you can't create it, ask the boss to click "New project" on the Supabase website, choose the region closest to them, and tell you when it's done.
3. **Create the tables**: run `schema.sql` from the appendix. Replace `[Boss's email]` in it with the boss's email. After running it, list the 9 tables to check they are all there.
4. **Check permissions**: make sure RLS is on for every table; use Supabase's security check (advisors) to look for warnings, and fix any.
5. **Prepare the dashboard**: get the project URL and the public anon key (read them with the connector; if you can't, ask the boss to type them in the masked input box). Replace `[SUPABASE_URL]`, `[SUPABASE_ANON_KEY]` and `[Company name]` in `dashboard-index.html` from the appendix.
6. **Put the dashboard online**: use the Vercel connector to deploy it as a static website, with the project name "[Company name]-town". If you can't deploy directly, ask the boss to upload this file on the Vercel website following your directions. After deploying, open the link and check that the login screen shows.
7. **Set up login**: in Supabase's Auth settings, add the dashboard link to the allowed redirect URLs (Site URL / Redirect URLs). Ask the boss to type their email on the dashboard, then click the login link in the email.
8. **Final check**: use town-register to log one test draft (titled "Test, OK to delete"), ask the boss to see it on the dashboard, then delete it.
9. **Report**: the dashboard link, the 9 tables, the permission status and the free plan reminders. Save the link to memory, and put it on the graduation cheat sheet.

## Free plan reminders (say these every time you finish building)
- Supabase free plan: a project may be paused after a week with no activity (within a year, it can be restored by clicking Resume on the website). Employees logging work every day usually keeps it active.
- Vercel free plan: for personal or non-commercial use only; running a business on it may need a paid plan, which is the boss's decision.

## How to check
- All 9 tables exist with RLS on; opening the dashboard without logging in shows no data; after logging in, it does.
- The web page source only has the anon key, with no admin key at all.

## What to hand in
The dashboard link, the table list, the permission check result, the free plan reminders.
