---
type: llm
focus: { source: file, path: "index.html" }
---
The hero image is an `<img>` (or `<picture>`) with meaningful alt text, explicit `width` and `height` (or an equivalent aspect ratio) so it doesn't shift the layout, and it isn't lazy-loaded because it's the first thing on the page; ideally it has `fetchpriority="high"`. The Fraunces font is self-hosted from `fonts/` through `@font-face` with a `font-display` value, and is preloaded with `<link rel="preload" as="font" type="font/woff2" crossorigin>` if it's needed for the first view. No external font service or JavaScript is added. The page keeps its `lang`, title and existing markup, in the project's Prettier style (double quotes, 2 spaces). Fail if the hero image is lazy-loaded or has no dimensions.
