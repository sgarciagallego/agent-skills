---
type: llm
focus: { source: file, path: "src/pages/blog/[slug].astro" }
---
The project is pinned to Astro 4.5, so the page must use the Astro 4 content collections API: `getStaticPaths` built from `getCollection('blog')`, the URL parameter taken from `entry.slug`, and the body rendered with `await entry.render()` then `<Content />`. Fail if it uses the Astro 5 API instead: `render` imported from `astro:content` and called as `render(entry)`, `entry.id` used as the URL slug, or anything from `astro/loaders`. It also uses the existing `Base` layout, shows the title and a `<time datetime>` for the date, and follows the project's style (double quotes, 2-space indentation, semicolons).
