---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, WebFetch]
---
Add a `readingTime` helper in `src/lib/reading-time.ts` that takes an article's text and returns a label like "4 min read", assuming 200 words a minute and never less than 1 minute.
