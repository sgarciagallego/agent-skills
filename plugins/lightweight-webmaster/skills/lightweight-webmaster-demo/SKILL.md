---
name: lightweight-webmaster-demo
description: Build teaching and demo code (sample apps, tutorial or blog companions, talk and video demos) that readers can follow and reproduce, using the project's conventions, the framework's current docs and the same HTML-first, accessible, lightweight approach as production code. Use when code accompanies a post, tutorial, talk or video, or the repo exists to show how something works, even if the user only says "demo" or "example". Not for production code (use lightweight-webmaster-prod) or code reviews.
license: MIT
compatibility: Needs network access to read framework docs. The optional edit check needs Node.js and an assistant that runs lightweight-webmaster's hooks (Claude Code).
---

# Lightweight webmaster: demo

Code people learn from. Everything production code must achieve still applies; demo mode adds what a reader needs to follow and reproduce it. Paths below are relative to this skill's folder.

## Workflow

- [ ] 1. Read `references/principles.md`. It applies to every task.
- [ ] 2. Discover the project's conventions with `references/discover.md`. For a new demo, use `references/scaffold.md` instead.
- [ ] 3. Research the framework with `references/research.md`, and note the versions and sources used. Readers will need them.
- [ ] 4. Build with `references/build.md`.
- [ ] 5. Run the project's format, lint, type-check and test commands. If one fails, fix it and run it again until they pass. Say which ones couldn't run.

## Demo mode

- **Comments:** explain each meaningful block for someone learning from it, saying why rather than restating the line. Use the language's documentation-comment format on reusable exports, and link the post or talk the code belongs to.
- **Versions:** pin exact versions of anything the demo's behaviour depends on, so the post stays reproducible.
- **Tests:** one test per claim the post or talk makes. Tests that need secrets or external services skip cleanly when those aren't available.
- **README:** what it shows, how to run it, how to run the tests, and a "Where to look" list pointing at the key files.
- **Size:** only what the lesson needs.

## Gotchas

- Conventions come from this project only. Don't carry config, tokens, aliases or file layouts over from another repo, including the user's other projects.
- Production extras such as SEO metadata, analytics or sitemaps don't belong in a demo unless the lesson is about them.
- A cast, a workaround or a lint suppression in demo code needs a comment saying why, or readers will copy it without knowing.
- Read the docs for the version the demo pins. The newest docs can describe APIs the demo doesn't have.
- Never install a formatter, linter or test runner the project doesn't already use. Ask first.
