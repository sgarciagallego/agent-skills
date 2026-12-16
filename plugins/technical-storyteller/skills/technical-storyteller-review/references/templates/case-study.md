<!-- Generated from core/references/templates/case-study.md by scripts/build.mjs. Edit that file, not this copy. -->

# Case study

**Based on:** common case-study practice (problem, process, outcome, what you'd do differently) and the tight register in `../writing-rules.md`. Sources are in `../sources.md`.

## Structure (vary the headings every time)

1. **Opening paragraph, outcome first:** who the client is, the writer's role ("Another developer and I led…", "I was the only developer on…"), dates, and what's live. No heading.
2. **The problem:** concrete, ideally a small real example. Name the people who needed something.
3. **One or two key decisions,** each with its trade-off and the reason, and a real code snippet from the repo.
4. **What was hard:** a constraint (a missing API seat, a framework change) and how it was handled.
5. **Outcome:** real numbers only (Lighthouse scores, PRs merged, client feedback the writer reported, launch dates).
6. **What's still open:** honest and specific.
7. **A link** to the live site, repo or related post where there is one.

## Rules

- Role level, not feature by feature. Explain what each piece of work enables.
- Images: keep the existing paths; captions are short and italic, (e.g. *The homepage.*).
- Quote primary docs for the technical reasoning, with links.
- Frontmatter: `title`, a `summary` line in plain words, a `description` of about 150–160 characters, and `publishDate`/`started`. Don't change existing dates.

## Checklist

- [ ] Every number and date comes from the writer or the repo.
- [ ] The headings aren't copied from another case study.
- [ ] The ending isn't the same "no tests yet" line as another case study.
- [ ] Private or confidential details are checked with the writer (some repos are internal).

## Voice notes

Tight register. If the reader may not be technical (for example a hiring manager), each technical step says what it gave the client. The profile's `## case-study` template note, if it has one, wins.
