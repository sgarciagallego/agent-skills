---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, WebFetch]
---
Add a newsletter signup to the footer: an email field and a subscribe button that posts to our existing `/api/subscribe` endpoint, with a validation message if the email is invalid. Put it in `src/components/Newsletter.astro` and add it to `src/components/Footer.astro`.
