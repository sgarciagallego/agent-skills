<!-- Generated from core/references/seo.md by scripts/build.mjs. Edit that file, not this copy. -->

# SEO and discoverability for posts and docs

## Titles, descriptions, slugs

- `<title>` about 50–60 characters: identifying words first, site name once at the end. The H1 matches the title.
- Meta description about 150–160 characters, with the point in the first 120.
- Title shape by page type: tutorial names what you build; how-to starts with a bare verb ("Render Storyblok rich text in RSC"); troubleshooting uses the exact error string.
- Use the words readers search with (from search console, issues, questions), not guesses.
- Slugs: lowercase, hyphenated, named for the task. A moved page gets a redirect.
- Blog posts: main keyword in the title, the first paragraph and one H2. Link to primary sources (MDN, RFCs, official docs) through the body. Under about 800 words reads as thin for a tutorial.

## Being quoted by search and AI tools

- Make a heading the question, with a self-contained 40–55-word answer directly under it.
- Numbered lists for steps, tables for comparisons, exact error strings in code spans.
- Each section makes sense quoted on its own: "Storyblok preview tokens are read-only", not "They are read-only".
- Keep values in text, never only in images. One task per page.
- `llms.txt` is optional.

## Structured data and versions

- Use `BlogPosting` for posts. Do not rely on HowTo rich results; Google withdrew them in 2023.
- For versioned docs, older versions set their canonical to the current version.
