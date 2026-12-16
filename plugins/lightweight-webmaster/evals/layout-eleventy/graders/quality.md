---
type: llm
focus: { source: file, path: "_includes/layouts/base.njk" }
---
The layout is a complete HTML document with a `lang` attribute, a viewport meta tag and a `<title>` built from the page's title. Its first focusable element is a skip link that targets the `<main>` element's `id`. It uses `<header>`, `<nav>`, `<main>` and `<footer>` landmarks, the navigation is a list of plain links, and the link for the current page has `aria-current="page"` (set from `page.url` or similar). It links `css/site.css`, outputs the content with `{{ content | safe }}`, adds no client JavaScript and uses tab indentation as `.editorconfig` sets. Fail if there is no skip link or no `<main>` landmark.
