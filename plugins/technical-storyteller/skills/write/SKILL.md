---
name: write
description: Write technical and professional pieces that read as human, not AI, in the writer's own voice, using the right best-practice template for the kind of piece. Use for blog posts, tutorials, explainers, opinion posts, case studies, CVs, cover letters, interview crib sheets, STAR answers, READMEs, release notes, changelogs, ADRs, RFCs and design docs, PR descriptions, talk abstracts and outlines, social posts and emails, and whenever the user asks for writing "in my voice" or "that doesn't sound like AI".
---

# Technical storyteller: write

Produce writing that (1) carries none of the known signs of AI writing, (2) sounds like the person it's written for, and (3) follows the best-practice shape for its kind. Work through the steps in order. Files named here are in this skill's `references/` folder unless a path says otherwise.

## Voice profile

Look for the writer's voice profile in this order, and use the first one found:

1. `.claude/technical-storyteller/voice-profile.md` in the current project
2. `~/.claude/technical-storyteller/voice-profile.md`

If there's a profile, it beats the generic voice guidance here: its registers, its samples and its `# Template notes`. A writing sample the user gives in the conversation beats the profile.

If there's no profile, write in a plain, neutral voice from `writing-rules.md`. Then tell the user once that the `profile` skill can build a profile from their own writing. Don't block the task on it.

## 1. Classify the piece

Pick one row. If two fit, ask which one the user means. The register is a default; the profile can change it.

| Kind of piece | Template | Register |
|---|---|---|
| Step-by-step build ("how to build X") | `templates/tutorial.md` | warm |
| Explaining how or why something works, a gotcha or a finding | `templates/explainer.md` | tight, with warm touches |
| Personal or opinion post, site news, a "why I…" | `templates/opinion-post.md` | warm |
| Case study | `templates/case-study.md` | tight |
| CV or CV section | `templates/cv.md` | tight |
| Cover letter | `templates/cover-letter.md` | warm-professional |
| Interview prep sheet | `templates/interview-crib-sheet.md` | notes |
| Answer to a behavioural question ("tell me about a time…") | `templates/star-answer.md` | spoken |
| README | `templates/readme.md` | neutral |
| Release notes, changelog, migration guide, deprecation | `templates/release-notes-changelog.md` | neutral |
| Architecture decision | `templates/adr.md` | neutral |
| RFC or design doc | `templates/rfc-design-doc.md` | tight |
| PR description or code review comments | `templates/pr-description.md` | neutral |
| Talk abstract or CFP | `templates/talk-abstract.md` | warm-professional |
| Talk outline, live demo or demo video script | `templates/talk-outline.md` | spoken |
| Social post or thread | `templates/social-post.md` | warm |
| Email | `templates/email.md` | warm |
| SEO for a post or docs page (titles, descriptions, slugs) | `seo.md` | n/a |

If nothing fits, use the closest template and say which one you used.

## 2. Get the brief

Answer these from the conversation, the repo or the user. Do not guess.

1. Who is the reader, and what are they trying to get done?
2. The exact stack and versions, where it's technical ("Next.js 16 App Router").
3. The one thing the reader should leave with.
4. What is out of scope.
5. Where the facts come from: a repo, a real run, docs, the user's notes. Every command, output, number, date and opinion needs a source. **Never invent an opinion, feeling, anecdote, result or number.** If one is missing, ask, or leave a visible `[TODO: …]`.

For anything longer than a page, agree an outline (headings only) with the user before writing prose.

## 3. Load the template and the voice

Read the template you picked, then `writing-rules.md`, then the profile if there is one (all of it the first time in a session; after that, the register and the template note you need). For this kind of piece they beat your defaults, in this order of strength: profile template note > profile > template > writing rules.

For code samples, follow `templates/tutorial.md` § Code samples.

## 4. Draft

Write the whole draft in the register from step 1, using the profile's markers for that register. Put the point or result in the opening lines. Use real code from the repo, never code you made up, and leave code, frontmatter dates and slugs untouched unless asked.

## 5. Remove the AI tells, twice

Read `ai-tells.md` and check the draft against every section. Fix what you find, then go through it a second time from the top, because one pass always leaves some behind. On the second pass, pay most attention to:

- not-X-but-Y contrasts, one-line closers, forced triads and trailing "-ing" phrases
- staged openers ("Here's the thing", "Let's dive in")
- headings, openers and closing lines that repeat the writer's other pieces, or the profile's "patterns to watch" (vary structure between pieces)
- the newer tells: runs of short punchy sentences, "rather than" corrections, procedural assurance ("ensuring", "preserving")
- the profile's "feedback you keep giving" list

## 6. Self-audit, then return

- [ ] Every fact, number, version and opinion has a source or is flagged `[TODO]`.
- [ ] Nothing from `ai-tells.md` is left that isn't deliberate.
- [ ] The register matches step 1, and the spelling follows the profile's locale throughout.
- [ ] The template's checklist passes.
- [ ] Read aloud, it sounds like the profile's samples, not a press release.

Return the finished piece. After it, list any `[TODO]`s and the facts the user needs to supply or check. If you wrote to a file, also list what you left alone on purpose (approved copy, code, quotes).

To check or rewrite text that already exists, use the `review` skill. To create or update a voice profile, use the `profile` skill.
