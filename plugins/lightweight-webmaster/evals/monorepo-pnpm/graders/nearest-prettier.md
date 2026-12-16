---
type: regex
pattern: "^(?!\\s*(?:\\*|//|/\\*)).*(\"|;\\s*$)"
flags: m
match: not_contains
target: { source: file, path: "packages/web/src/lib/slugify.ts" }
---
