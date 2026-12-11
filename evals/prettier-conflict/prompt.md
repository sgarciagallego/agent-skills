---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, WebFetch]
---
Add a `formatPrice` helper in `src/lib/format-price.ts` that turns an amount in pence into a pounds string like £12.50, and use it for the total in `cartSummary` in `src/lib/cart.ts`.
