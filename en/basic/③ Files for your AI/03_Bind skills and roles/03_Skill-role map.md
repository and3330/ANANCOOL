# Skill × role × platform map (Basic)

> 👉 **How to use this file**: work from top to bottom, one part at a time. When you see "📋 Copy all of this", copy **everything** in the box and paste it to Grok Bot. When you see ☐, tick the items one by one.

> Version: v1.6 (2026-12-01) | Basic.
"Platform" column: **Required** = can't be used without it; **Optional** = switches to manual mode without it; "—" = only uses Grok Bot itself.
"Everyone" = every employee gets it (deliverable-handoff, kb-lookup-writeback).


---

## ⭐ 1. The 17 skills

- 🟦 **1. org-builder**
  - Batch: 1
  - Skill: org-builder
  - Given to: General Manager
  - Platform needed: —
- 🟦 **2. gm-dispatch-rules**
  - Batch: 1
  - Skill: gm-dispatch-rules
  - Given to: General Manager
  - Platform needed: —
- 🟦 **3. request-ticket-routing**
  - Batch: 1
  - Skill: request-ticket-routing
  - Given to: General Manager, VP of Marketing, Customer Service Lead
  - Platform needed: —
- 🟦 **4. deliverable-handoff**
  - Batch: 1
  - Skill: deliverable-handoff
  - Given to: Everyone
  - Platform needed: Optional: Google Drive (without it, results come back in the chat)
- 🟦 **5. kb-lookup-writeback**
  - Batch: 1
  - Skill: kb-lookup-writeback
  - Given to: Everyone
  - Platform needed: **Required**: Notion
- 🟦 **6. approval-queue**
  - Batch: 1
  - Skill: approval-queue
  - Given to: General Manager, Personal Assistant
  - Platform needed: **Required**: Notion (Approval list page)
- 🟦 **7. daily-report**
  - Batch: 1
  - Skill: daily-report
  - Given to: General Manager
  - Platform needed: Optional: Notion
- 🟦 **8. marketing-copy-style**
  - Batch: 2
  - Skill: marketing-copy-style
  - Given to: Every platform writer, VP of Marketing
  - Platform needed: Optional: Notion (stores the style card)
- 🟦 **9. social-writer-workflow**
  - Batch: 2
  - Skill: social-writer-workflow
  - Given to: Every platform writer
  - Platform needed: **Required**: Notion (voice card)
- 🟦 **10. social-knowledge-carousel**
  - Batch: 2
  - Skill: social-knowledge-carousel
  - Given to: Idea Finder, every platform writer
  - Platform needed: — (Basic uses it for topic ideas and text drafts)
- 🟦 **11. threads-controversy-writer**
  - Batch: 2
  - Skill: threads-controversy-writer
  - Given to: Threads Writer
  - Platform needed: **Required**: Threads (paste popular posts to it by hand)
- 🟦 **12. comment-keyword-funnel**
  - Batch: 2
  - Skill: comment-keyword-funnel
  - Given to: Inbox Manager
  - Platform needed: **Required**: Zernio + social accounts
- 🟦 **13. post-registration**
  - Batch: 2
  - Skill: post-registration
  - Given to: Every platform scheduler
  - Platform needed: **Required**: Notion (post log)
- 🟦 **14. zernio-social-scheduling**
  - Batch: 2
  - Skill: zernio-social-scheduling
  - Given to: Every platform scheduler, Meta Posting Specialist
  - Platform needed: **Required**: Zernio + social accounts
- 🟦 **15. zernio-inbox-care**
  - Batch: 2
  - Skill: zernio-inbox-care
  - Given to: Inbox Manager, Customer Service Lead
  - Platform needed: **Required**: Zernio + social accounts
- 🟦 **16. zernio-analytics-report**
  - Batch: 2
  - Skill: zernio-analytics-report
  - Given to: Social Data Analyst
  - Platform needed: **Required**: Zernio + social accounts
- 🟦 **17. atlas-post-image**
  - Batch: 3
  - Skill: atlas-post-image
  - Given to: Idea Finder, every platform writer
  - Platform needed: **Required**: Atlas Cloud

Per batch: batch 1 = 7, batch 2 = 9, batch 3 = 1, total 17.


---

## ⭐ 2. Which skills each role gets (paste this in flow 3)

Everyone: deliverable-handoff, kb-lookup-writeback (not repeated in the table below).

- 🟦 **General Manager**
  - Its own skills: org-builder, gm-dispatch-rules, request-ticket-routing, approval-queue, daily-report
  - Platforms this role must be able to use: Notion
- 🟦 **Personal Assistant**
  - Its own skills: approval-queue
  - Platforms this role must be able to use: Notion
- 🟦 **VP of Marketing**
  - Its own skills: request-ticket-routing, marketing-copy-style
  - Platforms this role must be able to use: Notion
- 🟦 **Idea Finder**
  - Its own skills: social-knowledge-carousel, atlas-post-image
  - Platforms this role must be able to use: Atlas Cloud
- 🟦 **Social Data Analyst**
  - Its own skills: zernio-analytics-report
  - Platforms this role must be able to use: Zernio
- 🟦 **Inbox Manager**
  - Its own skills: comment-keyword-funnel, zernio-inbox-care
  - Platforms this role must be able to use: Zernio
- 🟦 **[Platform] Writer**
  - Its own skills: marketing-copy-style, social-writer-workflow, social-knowledge-carousel, atlas-post-image; the Threads Writer also gets threads-controversy-writer
  - Platforms this role must be able to use: Notion, Atlas Cloud
- 🟦 **[Platform] Scheduler**
  - Its own skills: post-registration, zernio-social-scheduling
  - Platforms this role must be able to use: Zernio, Notion
- 🟦 **Meta Posting Specialist**
  - Its own skills: zernio-social-scheduling
  - Platforms this role must be able to use: Zernio (Facebook, Instagram)
- 🟦 **Customer Service Lead**
  - Its own skills: request-ticket-routing, zernio-inbox-care
  - Platforms this role must be able to use: Zernio


---

## ⭐ 3. Platform → skills that use it (if you don't connect it, these switch to manual)

- 🟦 **Zernio**
  - Skills: comment-keyword-funnel, zernio-social-scheduling, zernio-inbox-care, zernio-analytics-report
- 🟦 **Notion**
  - Skills: kb-lookup-writeback, approval-queue, social-writer-workflow, post-registration, marketing-copy-style (optional), daily-report (optional)
- 🟦 **Social accounts**
  - Skills: Used through Zernio; threads-controversy-writer needs Threads
- 🟦 **Atlas Cloud**
  - Skills: atlas-post-image (images in flow 5)
