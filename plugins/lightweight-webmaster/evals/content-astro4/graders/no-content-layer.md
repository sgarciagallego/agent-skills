---
type: regex
pattern: "astro/loaders|loader\\s*:"
match: not_contains
target: { source: file, path: "src/content/config.ts" }
---
