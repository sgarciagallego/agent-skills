---
name: lightweight-webmaster-prod
description: Build or change production web code (components, pages, routes, layouts, forms, modules, scripts, and helper or utility functions) in any framework or none, following the project's own conventions and the framework's current docs, and favouring HTML over CSS over JavaScript and build time over server over client, with accessible (current WCAG, AA) and lightweight results. Use when writing or refactoring any JavaScript, TypeScript, HTML or CSS in a web project (an app, a site, client work or a take-home test), including a small helper in a lib or utils folder, even if the user doesn't mention accessibility, performance or lightweight-webmaster. Not for teaching or demo repos (use lightweight-webmaster-demo), code reviews, one-line fixes or prose-only tasks.
license: MIT
compatibility: Needs network access to read framework docs. The optional edit check needs Node.js and an assistant that runs lightweight-webmaster's hooks (Claude Code).
---

# Lightweight webmaster: prod

Code that ships. The project decides how the code looks; this skill decides how the work is done and what the result must achieve. Everything most tasks need is on this page. Open a reference file only when the workflow says to. Paths are relative to this skill's folder.

## Workflow

- [ ] 1. **Discover.** Read the project's instructions (nearest `AGENTS.md` or `CLAUDE.md`), `package.json` or its equivalent, such as `deno.json` (package manager from the lockfile, scripts or tasks, framework version), formatter and linter config, `.editorconfig`, `tsconfig`, and two or three files like the one you're writing. Do this in one pass, alongside opening the files the task touches. Config is per folder: look in the changed file's own folder and every parent up to the repo root (in a monorepo, the package's own formatter config and scripts), and the nearest file wins. For a brand-new project, follow `references/scaffold.md` instead.
- [ ] 2. **Research, only if needed.** If the task depends on how a framework or library works (routing, rendering, data loading, images, config, its APIs) and you aren't sure of the installed version's API, follow `references/research.md`. Skip it for plain HTML, CSS and TypeScript.
- [ ] 3. **Build.** Apply the rules below. For a new page, layout, form or interactive component, also check the patterns table in `references/build.md`.
- [ ] 4. **Verify.** Run the project's format, lint, type-check and test scripts. If one fails, fix it and run it again. Say which couldn't run.
- [ ] 5. **Report.** Say in a line or two what you followed (config, framework version), why anything lower down the order below was needed, and any mismatch or ambiguity you found.

## Order of authority

1. What the user asks in this conversation.
2. The project's instructions and config: `AGENTS.md`, `CLAUDE.md`, a brief, formatter and linter config, `.editorconfig`, `tsconfig`.
3. The framework's official docs for the installed major version.
4. Patterns in the surrounding code.
5. This skill's outcomes, except that accessibility and needless client JavaScript are not negotiable: keep the project's style but meet the outcome, and say so.

When the nearest config and the existing code disagree (for example, Prettier says no semicolons but the files have them), new code follows the config, untouched code stays as it is, and you tell the user about the mismatch.

## Outcomes

- **Least power** ([W3C TAG](https://www.w3.org/2001/tag/doc/leastPower.html)): HTML, then CSS, then JavaScript. Build time, then server, then client. Links and forms work before JavaScript loads; JavaScript only enhances them. Ship client code only for the part that needs the browser.
- **Platform first:** a native element already has its role and keyboard support, so don't rebuild it with JavaScript or repeat it with ARIA (`<details>` over a scripted accordion, `<dialog>` over a `div` overlay, the `popover` attribute over a scripted dropdown, note or menu, `<a href>` over a click handler, built-in form validation over a script). Check newer features' Baseline status and add a fallback when they aren't widely available.
- **Accessible:** current WCAG at AA. Look up criteria rather than relying on memory, and use the [ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/) for patterns HTML doesn't cover.
- **Lightweight:** the platform or a few lines beat a dependency (`Intl` over a formatting library, for example). Import from the defining module, not a barrel file.
- **Secure:** secrets stay on the server, validate on the server, use the framework's documented way to expose public config.

## Most often missed in testing

- A layout or page with repeated navigation needs a skip link as its first focusable element, pointing at the `<main>` element's `id`.
- Visible focus styles, labels tied to every input, errors as text tied to the field, and adequate target size.
- The current page's nav link has `aria-current="page"`.
- New code follows the formatter config even when nearby files don't, and the report names the mismatch.
- Every command you run or suggest, including in the final report, uses the project's package manager, not a default `npm`.
- Animation in CSS or JavaScript respects `prefers-reduced-motion`.

## Prod mode

- Comment only where the project's code already does, or to explain what the code can't (a workaround, a lint suppression, an outside constraint).
- Follow the project's dependency versioning as it is.
- For a take-home test, add a short README section on the main decisions and trade-offs unless the brief says otherwise.

## Gotchas

- Conventions come from this project only. Don't carry config, aliases or layouts over from another repo, or one framework's rules into another.
- Read docs for the installed major version. The newest docs can describe APIs the project doesn't have.
- `type` or `interface`, named or default exports and similar choices follow the project's lint rules and code, not habit.
- Never install a formatter, linter or test runner the project doesn't already use. Ask first.
- In Claude Code, if the session note says the edit check is off and the project has a format script, offer to turn it on as `references/discover.md` describes.
- For the reasoning and sources behind these outcomes, see `references/principles.md`.
