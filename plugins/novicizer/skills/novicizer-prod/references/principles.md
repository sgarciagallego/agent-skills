<!-- Generated from core/references/principles.md by scripts/build.mjs. Edit that file, not this copy. -->

# Principles

The plugin has no style of its own. How code looks (formatting, naming, folders, export style, CSS approach) always comes from the project. What the plugin insists on is the outcome, and every outcome links to the source that defines it. Look up current values at the source each time; don't rely on numbers remembered from training.

## Order of authority

1. What the user asks in this conversation.
2. The project's own instructions and config: `AGENTS.md`, `CLAUDE.md`, a brief, formatter and linter config, `.editorconfig`, `tsconfig`.
3. The framework's current official documentation, for the installed version.
4. Patterns already in the surrounding code.
5. These principles.

The principles below are the one exception to "the project wins": if a project pattern would break accessibility or ship needless JavaScript, follow the project's style but meet the outcome, and point out the difference.

## Rule of Least Power

Use the least powerful language that does the job ([W3C TAG, The Rule of Least Power](https://www.w3.org/2001/tag/doc/leastPower.html)). In practice:

- **Language:** HTML, then CSS, then JavaScript.
  - Native HTML first, because it carries meaning and accessibility: links, forms, buttons, disclosure, dialogs, popovers, built-in validation.
  - CSS next, for interaction and presentation state: open and closed states, validation styling, container-aware layout, parent-aware styling, positioning, motion.
  - JavaScript last, for what HTML and CSS can't do: data, calculations, state that must survive a reload or be shared, and live updates.
- **Rendering:** build time, then server, then client. Pre-render what doesn't change per request, render on the server what does, and ship client code only for the interactive part, as small and as late as possible.
- **Resilience:** links and forms work before JavaScript loads; JavaScript improves them.

CSS-only solutions must not cost accessibility: no meaning carried only by visual order or generated `content`, nothing hidden from assistive technology that should be read, and motion that respects the user's reduced-motion setting.

## Platform support

Before using a newer HTML, CSS or JavaScript feature, check its Baseline status on [webstatus.dev](https://webstatus.dev) or MDN. "Widely available" is safe; anything newer needs a fallback that still works. If the project states its own browser support (a `browserslist`, a brief), that wins.

## Accessibility

Meet the current W3C recommendation at level AA as a minimum. Check [w3.org/WAI/standards-guidelines/wcag](https://www.w3.org/WAI/standards-guidelines/wcag/) for the current version and its success criteria rather than relying on memory. Use the [ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/) for interactive patterns, and only reach for ARIA when no native element does the job.

## Lightweight

- Ship as little as possible to the browser. The platform or a few lines of code beat a dependency.
- Before adding a dependency: check whether the platform does it ([e18e module-replacements](https://github.com/es-tooling/module-replacements) lists native and lighter alternatives), then check its size and dependency tree.
- Import from the module that defines something, not through re-export-only barrel files.
- Lazy-load only code that is large or rarely used; each split chunk costs a request.
- For performance targets, use the current Core Web Vitals thresholds from [web.dev/vitals](https://web.dev/articles/vitals) and measure before and after a change.

## Secure by default

Secrets stay on the server. Validate and authorise on the server. Set security headers, including a Content Security Policy, where the framework or host configures them. Follow the framework's documented way to expose public configuration.

## Verify

Run the project's own format, lint, type-check and test commands before calling work done. If a command can't run, say which ones weren't run. Don't install a tool the project doesn't already use.
