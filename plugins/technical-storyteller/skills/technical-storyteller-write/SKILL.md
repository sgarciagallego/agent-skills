---
name: technical-storyteller-write
description: Turn the writer's outline, notes, excerpt or summary into a finished technical or professional piece that gets their message across to the reader, in their own voice, free of the signs of AI writing and using the right best-practice template. Use for blog posts, tutorials, explainers, opinion posts, case studies, CVs, cover letters, interview crib sheets, STAR answers, READMEs, release notes, changelogs, ADRs, RFCs and design docs, PR descriptions, talk abstracts and outlines, social posts and emails, and whenever the user asks for writing "in my voice" or "that doesn't sound like AI". Not for editing existing text (use technical-storyteller-review) or code.
license: MIT
compatibility: Works in any assistant that can read files. Runs an optional Node script (no dependencies) when the assistant can run commands. Reads an optional voice profile from the project or the user's config folder.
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

Pick the row for this piece. It gives the template and the default register, which the voice profile can change. If two rows fit, ask which one the user means; if none fits, use the closest and say which.

<!-- routing:start: generated from core/references/routing.md by scripts/build.mjs -->

| Kind of piece | Template | Register |
|---|---|---|
| Step-by-step build ("how to build X") | `references/templates/tutorial.md` | warm |
| Explaining how or why something works, a gotcha or a finding | `references/templates/explainer.md` | tight, with warm touches |
| Personal or opinion post, site news, a "why I…" | `references/templates/opinion-post.md` | warm |
| Case study | `references/templates/case-study.md` | tight |
| CV or CV section | `references/templates/cv.md` | tight |
| Cover letter | `references/templates/cover-letter.md` | warm-professional |
| Interview prep sheet | `references/templates/interview-crib-sheet.md` | notes |
| Answer to a behavioural question ("tell me about a time…") | `references/templates/star-answer.md` | spoken |
| README | `references/templates/readme.md` | neutral |
| Release notes, changelog, migration guide, deprecation | `references/templates/release-notes-changelog.md` | neutral |
| Architecture decision | `references/templates/adr.md` | neutral |
| RFC or design doc | `references/templates/rfc-design-doc.md` | tight |
| PR description or code review comments | `references/templates/pr-description.md` | neutral |
| Talk abstract or CFP | `references/templates/talk-abstract.md` | warm-professional |
| Talk outline, live demo or demo video script | `references/templates/talk-outline.md` | spoken |
| Social post or thread | `references/templates/social-post.md` | warm |
| Email | `references/templates/email.md` | warm |
| SEO for a post or docs page (titles, descriptions, slugs) | `references/seo.md` | n/a |

<!-- routing:end -->

Then find the voice profile as `references/routing.md` § Finding the voice profile describes. If there's no profile, write in the plain voice from `references/writing-rules.md`, and tell the user once that the technical-storyteller-profile skill can build one from their writing. Don't hold up the task for it.

## 2. Start from what the teller gives you

The teller's input is the blueprint. Before writing, pull out:

- **The message:** the one thing the reader should understand or be able to do afterwards, in the teller's words where possible. If you can't state it in a sentence, ask.
- **The key points,** in the teller's order. Each one must reach the finished piece. Change the order only when the reader needs something explained first, and say so.
- **What the reader already knows,** so you explain what they don't and skip what they do.

You may expand the input only to help the reader understand it: a definition, an example, a step, the context a point depends on, each from a real source. Don't add new claims, opinions or conclusions, and don't present anything as the teller's view that they didn't give.

Then answer these from the conversation, the repo or the user. Don't guess.

1. Who is the reader, and what are they trying to get done?
2. The exact stack and versions, where it's technical ("Django 5.1 on PostgreSQL 16").
3. The one thing the reader should leave with (the message above).
4. What's out of scope.
5. Where the facts come from: a repo, a real run, docs, the user's notes. Every command, output, number, date and opinion needs a source. **Never invent an opinion, feeling, anecdote, result, number or stake.**

Then sort what's missing into two kinds:

- **Needed:** the template can't work without it, and nothing in the brief gives or implies it (a tutorial with no versions, an opinion post with no reasons). Ask for all of these in one message before drafting. If the user can't answer now ("just go with it", or nobody is there to reply), leave a visible `[TODO: …]` for each.
- **Nice to have:** a detail the template marks optional, or one the brief already implies ("I found the cause" already says who did the debugging). Write without it. Don't ask, and don't leave a `[TODO]`.

A `[TODO]` costs the reader something, so keep them few. In a spoken piece (STAR answer, talk script) never put one inside the text; list what's missing after it instead.

For anything longer than a page, agree an outline (headings only) with the user before writing prose.

## 3. Load the template and the voice

Read the template from the step 1 table, then `references/writing-rules.md`, then the profile. Read all of the profile the first time in a session; after that, read the register and the template note you need.

If the writer has a `voice-samples.md` (`references/routing.md` § Finding the voice profile), read two or three passages from the register you're writing in before you draft. Real passages teach rhythm better than any description of it. Take from them how the writer opens, moves between points and lands an ending, and how long their sentences run. Never reuse a sentence, story or opinion from a passage: those belong to the piece they came from.

If the profile has `## Measured rates`, treat each as a ceiling for its register: a signature phrase, em dash or exclamation can appear up to the writer's own rate, and no more. Using a signature in every section is a tell of its own. For code samples, follow `references/templates/tutorial.md` § Code samples.

## 4. Draft

Write the whole draft in the register from step 1, using the profile's markers for that register. Put the point or result in the opening lines. Teach one idea at a time: explain a term the reader may not know where it first appears, and give an example before an abstract rule. Use real code from the repo, never code you made up, and leave code, frontmatter dates and slugs untouched unless asked.

## 5. Remove the AI tells, twice

If you can run Node, save the draft and run `node scripts/prose-check.mjs --locale <the profile's locale> <file>` (add `--signature "<phrase>"` for each signature phrase the profile lists). It counts what a careful read misses: sentence-length variation, even runs, tell phrases, locale spellings, signature phrases and `[TODO]`s. Its hits are leads to check in context, not verdicts. Fix, then run it again. If you can't run it, make the same checks by reading.

Then check the draft against every section of `references/ai-tells.md`, and the writer's own tells files (`references/routing.md` § Finding the writer's tells file), and fix what you find. Then go through it again from the top, because one pass always leaves some behind. On the second pass, pay most attention to:

- the shape, not just the words (`references/ai-tells.md` § 2): an even beat, paragraphs that all make the same moves, forced triads and numbered "First… Second… Third…" lists
- the tells your first pass added (§ 8): a fresh aphoristic closer, new fragments, "rather than" corrections, odd specific sentences smoothed into generic ones
- not-X-but-Y contrasts in every form ("wasn't just"), trailing "-ing" riders, staged openers and invented stakes
- headings, openers and closers that repeat the writer's other pieces or the profile's "patterns to watch"
- the profile's "feedback you keep giving" list

## 6. Self-audit, then return

- [ ] A reader of the kind from step 2 could explain the teller's message back after one read.
- [ ] Every key point from the teller's input is in the piece, and nothing they didn't say is presented as their view.
- [ ] Every fact, number, version and opinion has a source or is flagged `[TODO]`, and every `[TODO]` is for something the piece can't work without.
- [ ] Nothing from `references/ai-tells.md` or the writer's tells files is left that isn't deliberate.
- [ ] The register matches step 1, and the spelling follows the profile's locale throughout.
- [ ] The template's checklist passes.
- [ ] Read aloud next to a passage from the writer's samples, it sounds like the same person, not a press release.

Return the finished piece. After it, note any of the teller's points you reordered or could not fit, and list any `[TODO]`s and the facts the user needs to supply or check. If you wrote to a file, also list what you left alone on purpose (approved copy, code, quotes). For SEO titles and descriptions, see `references/seo.md`. External sources are listed in `references/sources.md`.

## 7. Learn from the writer's edits

When the writer edits a piece you drafted (they change the file, or paste back their version), compare their version with yours before doing anything else. Look for the corrections that say something about their voice: phrasing swapped for their own, sentences cut or merged, an opener or sign-off rewritten, a habit removed. Ignore fixes to facts.

If a kind of correction happens twice or more, or contradicts the profile, offer it as a proposed addition, quoting their before and after:

- to the profile's "Feedback you keep giving", for a voice correction ("cuts the recap paragraph every time")
- to their `ai-tells.local.md` (`references/routing.md` § Finding the writer's tells file), for a phrase they treat as a tell

Save only what they approve, in the profile's own folder, never in this skill's folder. If they say no, drop it and don't offer the same one again this session.
