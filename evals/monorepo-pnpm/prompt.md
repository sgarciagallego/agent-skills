---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, WebFetch]
---
Add a `slugify` helper in `packages/web/src/lib/slugify.ts` that turns a post title into a URL slug (lowercase, accents removed, words joined with hyphens), and use it for `slug` in `packages/web/src/lib/posts.ts`. Then tell me the commands to check it.
