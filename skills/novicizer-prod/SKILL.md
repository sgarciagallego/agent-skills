---
name: novicizer-prod
description: Build or change production web code (components, pages, routes, layouts, forms, modules, scripts, and helper or utility functions) in any framework or none, following the project's own conventions and the framework's current docs, and favouring HTML over CSS over JavaScript and build time over server over client, with accessible (current WCAG, AA) and lightweight results. Use when writing or refactoring any JavaScript, TypeScript, HTML or CSS in a web project (an app, a site, client work or a take-home test), including a small helper in a lib or utils folder, even if the user doesn't mention accessibility, performance or novicizer. Not for teaching or demo repos (use novicizer-demo), code reviews (use novicizer-review), one-line fixes or prose-only tasks.
license: MIT
compatibility: Needs network access to read framework docs. The optional edit check needs Node.js and an assistant that runs novicizer's hooks (Claude Code).
---

# Novicizer: prod

Code that ships. The project decides how the code looks; this skill decides how the work is done and what the result must achieve. Paths below are relative to this skill's folder.

## Workflow

- [ ] 1. Read `references/principles.md`. It applies to every task.
- [ ] 2. Discover the project's conventions with `references/discover.md`. For a brand-new project, use `references/scaffold.md` instead.
- [ ] 3. If the task depends on how a framework or library works (routing, rendering, data loading, images, config, its APIs), research it with `references/research.md` before writing code.
- [ ] 4. Build with `references/build.md`.
- [ ] 5. Run the project's format, lint, type-check and test commands. If one fails, fix it and run it again until they pass. Say which ones couldn't run.

## Prod mode

- Comment only where the project's code already does, or to explain what the code can't (a workaround, a lint suppression, an outside constraint). Match the project's comment style.
- Follow the project's dependency versioning as it is.
- For a take-home test, add a short README section on the main decisions and trade-offs unless the brief says otherwise.

## Gotchas

- Conventions come from this project only. Don't carry config, tokens, aliases or file layouts over from another repo, including the user's other projects.
- Don't assume one framework's conventions in another: a client directive, a `tsconfig` option or a folder rule from one framework can be wrong or harmful in the next. Check the installed framework's docs.
- Read the docs for the installed major version. The newest docs can describe APIs the project doesn't have yet.
- `type` or `interface`, named or default exports, and similar choices follow the project's lint rules and existing code, not habit.
- A native element already has its role and keyboard support. Don't add ARIA that repeats it, and don't rebuild it with JavaScript (a scripted accordion where a disclosure element works).
- Never install a formatter, linter or test runner the project doesn't already use. Ask first.
- Layouts and pages need a skip link where there is repeated navigation, visible focus and adequate target size. These were the checks most often missed in testing.
