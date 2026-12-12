<!-- Generated from core/references/build.md by scripts/build.mjs. Edit that file, not this copy. -->

# Build

Applies to components, pages, routes, modules and scripts.

## Contents
- Choosing the approach
- Common patterns
- Writing the code
- Before calling it done

## Choosing the approach

Work down each list and stop at the first option that works.

**Where it renders**
1. At build time, if the output doesn't change per request.
2. On the server per request, with data fetched on the server.
3. In the client, only for the part that needs the browser, as its own small piece.

**What it's made of**
1. Native HTML elements and attributes.
2. CSS for states, layout and motion.
3. JavaScript for data, logic and state that must persist or be shared.

Say in one line why a step lower down was needed when it is (for example, why a route can't be pre-rendered).

## Common patterns

Reach for the platform's own building blocks first, then check each one's Baseline status before relying on it (`references/principles.md`):

| Need | Start with |
|---|---|
| Show or hide a section | A disclosure element |
| Modal or non-modal overlay | A dialog element, or the popover attribute |
| Tooltip or menu position | CSS anchor positioning, with a fallback if not widely available |
| Form submission | A form that works without JavaScript, then enhanced |
| Validation | Built-in constraints and validation pseudo-classes, with errors as text tied to the field |
| Layout that adapts to its container | Container queries |
| Styling based on content or state | Relational and state selectors |
| Entrance, scroll or page-change animation | CSS transitions, view transitions or scroll-driven animation, respecting reduced motion |
| Lazy images or embeds | Native lazy loading, with dimensions set to avoid layout shift |
| Main image in the first view | Loaded eagerly with `fetchpriority="high"` and set dimensions, through the framework's image component if it has one |
| Fonts | System fonts, or self-hosted fonts with a `font-display` value, preloading only what the first view uses |
| Navigation | Links, not click handlers |

For interactive patterns that HTML doesn't cover, follow the ARIA Authoring Practices Guide pattern exactly, including keyboard behaviour.

## Writing the code

- Match the project's style for everything: naming, file layout, exports, typing, styling approach, comments (`references/discover.md`).
- Keep code where it's used; move it to a shared place only when a second place needs it.
- Add a dependency only after checking the platform and lighter options (`references/principles.md`), and say why it's worth its weight.
- Errors and messages say what was expected and what to do next.
- No secrets in code, logs or client bundles.

## Before calling it done

1. Run the project's own format, lint, type-check and test commands. Say which ones couldn't run.
2. Check the result works with the keyboard alone and makes sense without styles or JavaScript where that's expected.
3. If the change ships to the browser, say what it adds to the client (new dependency, new client code) and why.
