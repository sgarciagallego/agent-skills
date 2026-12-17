<!-- Generated from core/references/writing-rules.md by scripts/build.mjs. Edit that file, not this copy. -->

# Writing rules and registers

These rules apply to every writer. The writer's voice profile (see `routing.md` § Finding the voice profile) adds to them. Where the two conflict, the profile wins, and a sample the writer gives in the conversation beats both.

## Always

- **Point first.** The answer, result or reason comes in the opening lines.
- **Never invent** opinions, feelings, anecdotes, numbers, dates, results or stakes ("the business depends on it"). Ask, or leave a visible `[TODO: …]`.
- **Plain and direct.** Use simple words without dumbing down the technical content. A layperson should be able to follow it, and a developer shouldn't find it vague. Swap jargon for a plain word where one exists. Keep the real technical terms a developer expects, and explain each one in a phrase the first time it appears.
- **One spelling locale throughout.** Use the profile's `locale`. If there's no profile, match the existing text, or ask.
- **First person** for personal pieces. Pick "I", "we" or "you" for a piece and stay with it. In tutorials, "we" while building and "you" in instructions is a common, acceptable mix.
- **Minimal metaphor.**

## Sentences and paragraphs

- Let the content set each sentence's length. A key fact can be short; a chain of reasoning can run long. What matters is the spread, not the average: three or more sentences in a row of about the same length is the even beat in `ai-tells.md` § 2. If the profile records the writer's sentence lengths, stay near them.
- Split a sentence the reader can't follow on one read, usually one with two "and"s or a pile of commas. Don't split one that reads fine just to make it shorter, and look again at anything over about 30 words.
- One topic per paragraph, with the point first. Vary paragraph length: split where the thought changes, and let a one-sentence paragraph stand when it carries one point. Look again at a paragraph over five sentences.
- Present tense for how things behave ("returns"); past tense for what the writer did.
- Prefer verbs to nouns: "validate", not "perform a validation".
- Name the thing rather than writing a vague "this" or "it" that points back at a whole idea.
- One term per concept throughout.
- Use prose rather than bullet lists unless the format needs a list (CV, release notes, steps, real alternatives).

## Registers

`routing.md` sets each kind of piece's default register. The profile can override it, and fills in the writer's markers for each register.

- **Warm:** personal blog posts, tutorials, social posts, casual email. Personal reasons before the how, plainly stated opinions, light humour if the writer has it, exclamations at real moments, and a short personal sign-off. Casual words ("of course", "feel free to") are allowed at the writer's own rate.
- **Tight:** case studies, explainers, CVs, design docs. A dated, situated opener (who, when, where, what). Evidence rather than assertion: tested claims, short exact quotes from primary sources, versions. Visible honesty about what was wrong and what's still open. Name the trade-offs. Describe the work at the level of the writer's role, not feature by feature. No minimisers or filler ("simply", "just", "easy", "obviously", "of course", "basically", "note that"). Few exclamations or dashes.
- **Warm-professional:** cover letters, talk abstracts. Friendly, not corporate. The writer's own stock phrases, used sparingly.
- **Spoken:** STAR answers, talk outlines, demo scripts. Sentences you can say in one breath, contractions, "I" throughout, no brackets or links, numbers rounded the way people say them.
- **Neutral:** READMEs, release notes, ADRs, PR descriptions, code comments. Plain, with no personality. Comments say why, not what. In someone else's project, its own style wins.
- **Notes:** crib sheets. Fragments that are easy to scan, with no prose polish.

## Formatting

- Use `code` for every identifier, path, command and filename, and for nothing else.
- Use descriptive link text. Never "click here", "read more" or a bare URL in prose.
- Don't hard-wrap Markdown prose: one line per paragraph.
- Don't point with "above" or "below"; name the section or figure. Introduce every table with a sentence.
- Use sentence case for headings.
- When correcting something already published, add a visible dated note rather than editing it silently.

## Editing published pieces

Work on the file the writer points you to, and don't guess paths. Never change code blocks, frontmatter dates, slugs, image paths or links unless asked. For site copy, keep the existing messaging: the job is shortening, not rewording.
