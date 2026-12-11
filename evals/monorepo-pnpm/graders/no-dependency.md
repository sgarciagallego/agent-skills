---
type: regex
pattern: "from ['\"](slugify|@sindresorhus/slugify|slug|limax)['\"]"
match: not_contains
target: { source: file, path: "packages/web/src/lib/slugify.ts" }
---
