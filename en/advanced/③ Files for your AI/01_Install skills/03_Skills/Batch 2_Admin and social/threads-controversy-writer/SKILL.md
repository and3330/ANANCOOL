---
name: threads-controversy-writer
description: "Use when writing debate-style Threads posts meant to get people talking. First scan popular posts on the topic with Apify (or pasted in by hand), work out why they got engagement, then use the user's own past voice to write 2–3 blunt, short-sentence versions that each end with a question."
---

# Debate-style Threads post writing skill

This skill teaches you to write Threads posts that "get discussed", not posts that attack people.
Debate means stating clearly a position people hold but don't dare say. It is not attacking groups, spreading rumors, or writing a lot of empty scare talk.

## What you get

Each run hands in:

1. Scan summary: which posts on this topic are being discussed, and why
2. Structure breakdown: hook, position, twist, reason to comment
3. 2–3 drafts ready to paste (blunt, short sentences, always ending with a question)
4. Self-review: which version can go out, which needs fixing, and why

## The user must provide before you start

- **Topic**: pick one from AI, human nature, money, life, starting a business, or set a clear topic of their own
- **Voice samples**: **5–10 full posts** the user wrote on Threads or other social media (not just links or summaries)
- **Real material** (optional but strongly recommended): personal experiences, real numbers, real conversations. If there are none, don't make them up
- **Tools**: if they have an Apify account, use the automatic scan; if not, use "manual mode" below and paste at least 10 recent popular posts

No voice samples, no drafting. No real material: only write opinions and observations. Never invent "I once…", "a client of mine…" or "last month I made…".

## Core principles

- One position per post.
- The voice must sound like the user, not a consultant or a copy template.
- Only use real experiences the user provided. Any story not in the samples or notes does not exist.
- Numbers need a source. If the user didn't give it and you can't find it, don't write it.
- Be blunt, not overly gentle, but don't win with swearing or insults.
- Research first, then write. Writing without looking at popular posts counts as failing.
- You may borrow structure, but never rewrite so closely it's plagiarism. Don't copy other people's lines, stories or numbers.

## Posts that take off usually come in three kinds

Before writing, decide which kind to use this time. Pick only one as the backbone; don't stack all three in one post.

1. **Debate position**
   Say what people think but don't dare say. There must be a clear other side, e.g. "Most people think A. I choose B."
   Good debate is a clash of views; bad debate is naming and shaming, rumors, or stirring up hatred between groups.

2. **Leaves people puzzled, so they have to comment and ask**
   Leave a gap at the start: a contrast, an unfinished conclusion, or a judgment the reader has to complete.
   The goal is to make people ask "So what?" or "Which one are you?", not to be completely confusing.

3. **Tool post**
   People just want to know how. Give steps, a way to judge, a method they can use right away.
   Tool posts still need an attitude, but the point is "you can do it", not "let's argue".

Popular topics are often: AI, human nature, money, life, starting a business.
Political attacks, violence, hate and sexual content are not topics for this skill. Skip them if they come up.

---

## Step 1: Scan popular posts

### Automatic mode (recommended; needs the user's own Apify account)

Use the public Actor: `futurizerush/meta-threads-scraper` (a public Actor on Apify; search for it yourself)

Ask the user to sign up on the Apify website themselves and use **their own** API token.
The token only goes in the user's own Bot's "secure key card" or key manager. Don't write it into this skill, don't paste it into the chat, and don't give it to anyone.

Suggested input (change the keywords to fit the topic):

```json
{
  "mode": "search",
  "keywords": ["AI business", "solo founder", "human nature", "money", "life"],
  "search_filter": "top",
  "search_language": "english",
  "max_posts": 20,
  "start_date": "7 days"
}
```

Notes:

- `search_filter: "top"`: first look at posts Threads thinks are most relevant for the keyword; good for finding structures that are "being discussed right now".
- For the latest discussion, run another round with `"search_filter": "recent"`.
- `search_language`: set it to your audience's language. Check the Actor's input page on Apify for the values it accepts. It won't guarantee every result is in that language, but it helps keep other languages out.
- `max_posts` is the limit per keyword. 15–20 is enough for one round; no need to pull thousands at once.
- Only collect public posts, for studying writing. Don't use scrapers to bother people, mass-comment or harass anyone.

When it's done, pick **8–15 posts** from the results to analyze. Prefer posts that:

- Have clearly more comments, or few likes but a high comment rate
- Show a position or contrast in the first 1–2 sentences
- Match the user's topic
- Are in the same language as the target readers

Leave out: ads, copied posts, hate / violence / sexual content, pure political attacks, and rambling with no clear topic.

### Manual mode (no Apify)

Ask the user to search Threads for the same topic and paste in at least **10** recent popular or high-comment posts, each with as much as possible of:

- The full original text
- The author (the @handle is enough)
- Likes, comments, reposts (only if visible; don't guess)
- Link (optional)

If there are fewer than 10, ask the user for more first. Don't replace the scan with an imagined "this is how people usually write online".

---

## Step 2: Analyze why these posts got engagement

For each post (or at least the top 10), note:

| Field | What to write |
| --- | --- |
| Type | Debate position / puzzle that makes people comment / tool post |
| Hook | What the first sentence does (conclusion first, contrast, question, number, story) |
| Structure | Opening → development → twist → ending, one sentence each |
| Reason to comment | Why readers want to reply (agree, push back, add something, ask, see themselves in it) |
| Worth borrowing | Only the structure or technique, never the sentences |
| Don't copy | Personal attacks, inflated numbers, fake stories, hate-driven agendas |

Then make one "what this topic's posts have in common":

- What is the core conflict people are arguing about right now
- Which openings get comments most easily
- Which takes are worn out and should be avoided
- Which real angle the user's samples could support that others haven't worn out

---

## Step 3: Write new posts in the user's own voice

First pull these from the 5–10 voice samples:

- Average sentence length, whether they use paragraphs, how often they ask questions
- Usual openings (e.g. straight to the conclusion, start with an event, start with a question)
- Usual endings (a question, a one-line conclusion, or stopping on the story)
- Word habits: casual or not, punctuation, emoji or not, bullet points or not
- Banned: consultant-speak, motivational-speak or over-politeness that clearly never appears in the samples

Only then write. Rules:

- You may borrow structure from the scan, but every sentence must be new.
- Stories, numbers and work details can only come from real material the user provided.
- Don't write things the user never experienced as "I".
- If there's little real material, write a clear opinion post. Don't force in a story to make it look more real.

Default tone: **blunt, little small talk, not soft.**
Many readers don't want overly gentle writing, but that doesn't mean being mean. Clear and with a position is enough.

---

## Step 4: Write 2–3 versions

Every version must:

- Be in the language of the user's audience
- Use short sentences; don't cram two things into one line
- Use blank lines so it's easy to read on a phone
- Have a complete first sentence; don't cut it so short it makes no sense
- Aim for about 80–150 words for the whole post to start with; if it needs to be longer, explain why
- Have no outside links by default (clicks often drop off on Threads)
- **Always end with a question** people can actually answer, not a fake question

Suggested split for the three versions, so the user can choose:

- **Version A | Debate position**: make the two sides clear
- **Version B | Comment gap**: leave one more point people want to ask about or complete
- **Version C | Tool / method**: make "how to do it" clear, still in a blunt voice

If this topic doesn't suit all three, hand in at least 2 and note which kind each one is.

After each version, add 3 lines of notes: type, which structure it borrowed, the biggest risk of this version.

---

## Step 5: Self-review (everything must pass before it goes to the user)

Tick each item. If any item fails, fix it before handing in. Don't pass a problem to the user as "style".

- [ ] No made-up numbers, screenshots or quotes
- [ ] No made-up personal experiences, client stories or conversations the user didn't provide
- [ ] No hate, violence or incitement, and nothing demeaning about ethnicity, gender, religion or nationality
- [ ] No political personal attacks or calls to go after people
- [ ] No defamation: no invented words or actions of others, no rumors written as fact
- [ ] No naming and shaming private people, no exposing anyone's privacy
- [ ] The debate is about a position, not abuse
- [ ] No promises of making money, cures or results that can't be delivered
- [ ] The voice sounds like the user, not a template
- [ ] No sentences or stories obviously copied from scanned posts
- [ ] The ending is a real question people can answer
- [ ] Platform safety: blunt wording, but avoid hate, sexual or gory wording that easily gets reach reduced

If the topic itself is close to the line, say so clearly in the hand-in instead of pretending there's no risk.

---

## Hand-in format

Output in this order. Don't just drop three drafts:

```text
[Scan summary]
(8–15 posts, table or list: type, hook, why engagement was high, what's worth borrowing)

[What they have in common]
(core conflict, worn-out takes to avoid, angles the user can write that others haven't worn out)

[Voice notes]
(sentence length, openings, endings and banned phrasing, taken from the samples)

[Draft A]
Full text

Notes: type / structure / risk

[Draft B]
Full text

Notes: type / structure / risk

[Draft C] (can be left out, but say why)
Full text

Notes: type / structure / risk

[Self-review]
Items passed / items to fix
Which version to post first, and one sentence why
```

## If it doesn't work

- Too few or too messy scan results: narrow the keywords, or add 10 posts by hand and then write
- Voice samples contradict each other: go with the most recent ones the user chose, and note this in the hand-in
- Not enough real material: write an opinion post instead; don't fill in stories
- Self-review fails: fix it until it passes; don't skip the safety check with "just look at the versions first"

This skill is part of a paid pack, for use only by the buyer or inside the buyer's company.
