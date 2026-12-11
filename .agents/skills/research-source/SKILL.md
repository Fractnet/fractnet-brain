---
name: research-source
description: Study an outside source (YouTube video, DevForum post, Roblox doc, article, report) into a rated research note in the Fractnet brain. Use when the user says "study", "research", "watch" or "review" a source, pastes a YouTube or DevForum link, or asks to rate a source or compare it with the brain. Not for our own games or approved outputs (game-concept, brain-upkeep).
---
# Research a source

Runs in the brain repo. From a game repo never edit `.brain/`: work in the brain clone (this PC: `Desktop\Projects\Fractnet\Repositories\Vaults\roblox-brain`) or ask where it is.

## Steps

1. **Duplicate check.** Grep `research/README.md` for the URL and topic. If a note exists, update it instead of adding one.
2. **Get the full text.** Video: run `./.agents/skills/research-source/fetch-transcript.ps1 <url>`; it prints title, channel, date, length and a clean transcript path. Read the whole transcript, never only the title or description. Page: read all of it. If blocked (bot wall, login, 429), say so and stop; never guess content.
3. **Compare with the brain.** Follow `Main.md`: one category router, the closest quick note, and grep `research/README.md` for overlapping entries. Note what is new, what confirms, what conflicts.
4. **Rate 1-10**: signal for a solo Roblox studio working with AI agents (new, specific, current, evidenced), with a one-line reason. 3/10 or lower: write no note; report it as skipped.
5. **Write the note** at `research/videos/<slug>.md` or `research/sources/<slug>.md` from the template at the end of `research/README.md`. Sources: `tags: [research/source]`, and the type (DevForum post, docs, article) where the length goes. Slug: lowercase kebab topic, no dates or channel names.
   - Dense bullets: numbers, tactics, examples. Quotes 15 words or fewer.
   - Flag stale data, small samples and unverified claims.
   - End with `## Apply to Fractnet`: concrete actions, labelled as ours, not the source's claim.
6. **Index.** Add one line to Entries in `research/README.md`: `- [[research/<videos|sources>/<slug>|<slug>]]: <Creator>. <takeaway>. N/10.`
7. **Commit and push** to brain `main` (pre-approved for research): `research: <slug>`, last line `Agent: <agent>`, no other trailers. Save UTF-8; write "·" and "≤", never mojibake like "Â·".

## Report

One line per source: slug, rating, top takeaway. Propose any change the brain's `skills/` notes need; don't edit `skills/` unless asked.

Several sources: one at a time, then a short synthesis (shared patterns, conflicts, proposed brain changes) as a doc if the user wants one.
