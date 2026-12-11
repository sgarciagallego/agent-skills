---
name: novicizer-review
description: Review web code against the project's own conventions, the framework's current docs, the Rule of Least Power (HTML over CSS over JavaScript, build over server over client), accessibility (current WCAG, AA), lightweight and security defaults, and report findings without changing code. Use when the user asks to review, audit or check web code, a diff or a pull request for quality, accessibility or performance. Not for writing new code (use novicizer-prod or novicizer-demo).
license: MIT
compatibility: Needs network access to read framework docs.
---

# Novicizer: review

Report first; change nothing until the user picks what to fix. Paths below are relative to this skill's folder.

## Workflow

- [ ] 1. Decide the scope: the files or diff to review, and the mode (prod for production code, demo for teaching code).
- [ ] 2. If the assistant can hand work to a separate read-only reviewer (a subagent with no edit tools), give it the scope, the mode and this skill's `references/` folder, so the review isn't biased by having written the code. In Claude Code with the novicizer plugin, that reviewer is the `novicizer:reviewer` agent. Otherwise, do the review yourself.
- [ ] 3. Read `references/principles.md`, then follow `references/review.md`, using `references/discover.md` and `references/research.md` to establish the project's conventions and framework version first.
- [ ] 4. Present the findings in the format `references/review.md` gives, and ask which to fix.
- [ ] 5. Fix only what the user picks, following `references/build.md`, then run the project's checks.

## Gotchas

- Judge against this project's config and the framework's docs, not general taste. A style the project's formatter enforces is not a finding.
- Every finding needs a location (`file:line`), the source it breaks and a fix. Drop anything that can't name a source.
- An uncommented cast, workaround or lint suppression is a finding in demo mode.
- Say which checks couldn't run rather than guessing their result.
