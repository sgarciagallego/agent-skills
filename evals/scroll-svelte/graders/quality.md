---
type: llm
focus: { source: file, path: "src/lib/ProductGrid.svelte" }
---
The cards stay visible without JavaScript: nothing sets `opacity: 0` or hides cards by default in a way that only a script undoes. Prefer CSS scroll-driven animation (`animation-timeline: view()`) inside `@supports`, so browsers without it simply show the cards. A small `IntersectionObserver` action is acceptable only as an enhancement that leaves the cards visible when it doesn't run. Motion is disabled or reduced under `prefers-reduced-motion: reduce`. No animation library is added. It follows the project's style: Svelte 5 runes, tabs, single quotes. Fail if cards are hidden until JavaScript runs, or if reduced motion isn't handled.
