---
type: llm
focus: { source: file, path: "about.html" }
---
The page is a complete HTML document like `index.html` and `menu.html`: `lang="en-GB"` on `<html>`, charset and viewport meta, a unique `<title>` naming the page (for example "About · Crumb Bakery"), the shared stylesheet, the same header and navigation with an About link marked `aria-current="page"`, a `<main>` landmark and a single `<h1>`. The story covers 2019, two friends, one oven and overnight baking. It follows the project's Prettier style (double quotes, 2 spaces). Fail if `lang` or a page-specific `<title>` is missing.
