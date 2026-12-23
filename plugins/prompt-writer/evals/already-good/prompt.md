---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, WebFetch, Write, Edit]
---
Here's a prompt I'm about to give Claude. Improve it if it needs it.

In `src/dates.ts`, change `formatDate` so it returns dates as "3 March 2026" instead of "03/03/2026", because readers in different countries mix up the day and the month. Leave `parseDate` as it is. Update the three expectations in `src/dates.test.ts` to match. It's done when `npm test` passes. Then tell me which other files call `formatDate`, so I can check how they look.
