---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, WebFetch]
---
Set up a blog with content collections. Posts are Markdown files in `src/content/blog/` with a title, a publish date and a description; there's one already. Add a `/blog` page that lists posts newest first, and a page per post at `src/pages/blog/[slug].astro`. Use the existing `Base` layout.
