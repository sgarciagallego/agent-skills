<!-- Generated from core/references/templates/tutorial.md by scripts/build.mjs. Edit that file, not this copy. -->

# Tutorial

**Based on:** Diátaxis, tutorials vs how-to guides; Google developer documentation style guide; devrel guidance adapted from Timonwa, techtrailhead and Postman-Devrel. Sources are in `../sources.md`.

## Pick the right type first (Diátaxis)

- **Tutorial:** the reader learns by building something. Every step must work for every reader; show early and often what they should see; keep explanation to a minimum (link out instead); ignore options and alternatives.
- **How-to:** a competent reader wants to solve one problem. Start from the reader's goal, use actions only, and leave out the teaching. Title it "How to X".
- If the piece mainly explains *why*, use `explainer.md` instead. Mixing teaching and explaining is the most common failure.

## Structure

1. **Title** naming the technology and the outcome ("How to add full-text search to a Django site"). Avoid "Ultimate guide", "Mastering", "Everything you need to know".
2. **Opening.** The writer's personal reason this matters (warm register), then what the post builds, within the first few short paragraphs.
3. **Prerequisites:** tools with versions, accounts and time needed. Keep it brief for a small tutorial.
4. **The end result early:** a screenshot, live link or finished snippet.
5. **Steps,** under sentence-case H2s named for what they do ("Indexing posts when they're saved"). Each step has runnable code, what changed and why, and what the reader should see.
6. **Gotchas:** a section named for its content ("Problems with special characters"), not "Tips". It includes the exact error text, the cause and the fix.
7. **Close:** a short recap, the writer's own take on when to use this, a link to the repo, and a sign-off.

## Code samples

- One sample answers one question, about 30 lines at most. Introduce each with a sentence. In warm posts, use the writer's own lead-in style from the profile.
- In tutorials, put the file path as a comment on the first line, and say whether the block replaces the file or adds to it. Keep functions whole; show the full file where the reader could lose their place.
- Mark omitted code with a comment in the language (`// Configure the client`). Never leave the thing being taught as a comment.
- Placeholders in `UPPER_SNAKE`, followed by a "Replace the following:" list. Secrets come from environment variables.
- Example values: `example.com`; IPs in `192.0.2.0/24`; UK phone numbers `07700 900xxx`.
- One command per block, no `$` prompt; output goes in its own block. Lines under 80 characters. Use one fence label throughout (`ts` or `typescript`, not both).
- Pin versions in install commands. Before publishing, run the whole tutorial from a clean checkout, copying from the rendered page.
- Images: two or three at most, each with alt text and a caption saying what to notice. Never put code in an image.

## Checklist

- [ ] Every step was run; outputs come from a real run.
- [ ] Versions are stated ("Django 5.1, PostgreSQL 16").
- [ ] The companion repo matches the post.
- [ ] No minimisers in the instructions themselves ("just run…"). Casual asides are fine.
- [ ] The title is about 50–60 characters and the description about 150–160 (see `../seo.md`).

## Voice notes

Warm register: a personal opener, plain transitions, an exclamation when something works, an opinion in the close and a varied sign-off, all in the writer's own markers from the profile. A short tutorial can skip a Prerequisites heading and give the versions in the opening. Link to primary docs and to people the writer rates, with real links only. The profile's `## tutorial` template note, if it has one, wins.
