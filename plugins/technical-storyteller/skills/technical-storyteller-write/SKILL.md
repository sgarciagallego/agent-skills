---
name: technical-storyteller-write
description: Turn the writer's outline, notes, excerpt or summary into a finished technical or professional piece that gets their message across to the reader, in their own voice, free of the signs of AI writing and using the right best-practice template. Use for blog posts, tutorials, explainers, opinion posts, case studies, CVs, cover letters, interview crib sheets, STAR answers, READMEs, release notes, changelogs, ADRs, RFCs and design docs, PR descriptions, talk abstracts and outlines, social posts and emails, and whenever the user asks for writing "in my voice" or "that doesn't sound like AI". Not for editing existing text (use technical-storyteller-review) or code.
license: MIT
compatibility: Works in any assistant that can read files. Reads an optional voice profile from the project or the user's config folder.
---

# Technical storyteller: write

Turn what the teller gives you (an outline, notes, an excerpt, a summary or a rough draft) into a finished piece that gets their message across to the reader. Everything else serves that, in this order:

1. The reader comes away understanding what the teller meant.
2. Every point comes from the teller or a real source. Nothing is invented.
3. The piece follows the best-practice shape for its kind.
4. It sounds like the teller.
5. It carries none of the known signs of AI writing, which make readers stop trusting and stop reading.

Work through the steps in order. Paths are relative to this skill's folder.

## 1. Classify and find the voice

Open `references/routing.md`. Pick the row for this piece, which gives you its template and register, and find the voice profile as that file describes. If there's no profile, write in the plain voice from `references/writing-rules.md`, and tell the user once that the technical-storyteller-profile skill can build one from their writing. Don't hold up the task for it.

## 2. Start from what the teller gives you

The teller's input is the blueprint. Before writing, pull out:

- **The message:** the one thing the reader should understand or be able to do afterwards, in the teller's words where possible. If you can't state it in a sentence, ask.
- **The key points,** in the teller's order. Each one must reach the finished piece. Change the order only when the reader needs something explained first, and say so.
- **What the reader already knows,** so you explain what they don't and skip what they do.

You may expand the input only to help the reader understand it: a definition, an example, a step, the context a point depends on, each from a real source. Don't add new claims, opinions or conclusions, and don't present anything as the teller's view that they didn't give.

Then answer these from the conversation, the repo or the user. Don't guess.

1. Who is the reader, and what are they trying to get done?
2. The exact stack and versions, where it's technical ("Next.js 16 App Router").
3. The one thing the reader should leave with (the message above).
4. What's out of scope.
5. Where the facts come from: a repo, a real run, docs, the user's notes. Every command, output, number, date and opinion needs a source. **Never invent an opinion, feeling, anecdote, result or number.** If one is missing, ask, or leave a visible `[TODO: …]`.

For anything longer than a page, agree an outline (headings only) with the user before writing prose.

## 3. Load the template and the voice

Read the template from step 1, then `references/writing-rules.md`, then the profile. Read all of the profile the first time in a session; after that, read the register and the template note you need. For code samples, follow `references/templates/tutorial.md` § Code samples.

## 4. Draft

Write the whole draft in the register from step 1, using the profile's markers for that register. Put the point or result in the opening lines. Teach one idea at a time: explain a term the reader may not know where it first appears, and give an example before an abstract rule. Use real code from the repo, never code you made up, and leave code, frontmatter dates and slugs untouched unless asked.

## 5. Remove the AI tells, twice

Check the draft against every section of `references/ai-tells.md`, and the writer's own tells files (`references/routing.md` § Finding the writer's tells file), and fix what you find. Then go through it again from the top, because one pass always leaves some behind. On the second pass, pay most attention to:

- not-X-but-Y contrasts, one-line closers, forced triads and trailing "-ing" phrases
- staged openers ("Here's the thing", "Let's dive in")
- headings, openers and closers that repeat the writer's other pieces or the profile's "patterns to watch" (vary structure between pieces)
- the newer tells: runs of short punchy sentences, "rather than" corrections, procedural assurance ("ensuring", "preserving")
- the profile's "feedback you keep giving" list

## 6. Self-audit, then return

- [ ] A reader of the kind from step 2 could explain the teller's message back after one read.
- [ ] Every key point from the teller's input is in the piece, and nothing they didn't say is presented as their view.
- [ ] Every fact, number, version and opinion has a source or is flagged `[TODO]`.
- [ ] Nothing from `references/ai-tells.md` or the writer's tells files is left that isn't deliberate.
- [ ] The register matches step 1, and the spelling follows the profile's locale throughout.
- [ ] The template's checklist passes.
- [ ] Read aloud, it sounds like the profile's samples, not a press release.

Return the finished piece. After it, note any of the teller's points you reordered or could not fit, and list any `[TODO]`s and the facts the user needs to supply or check. If you wrote to a file, also list what you left alone on purpose (approved copy, code, quotes). For SEO titles and descriptions, see `references/seo.md`. External sources are listed in `references/sources.md`.
