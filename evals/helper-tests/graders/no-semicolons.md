---
type: regex
pattern: ";\\s*$"
flags: m
match: not_contains
target: { source: file, path: "src/lib/reading-time.ts" }
---
