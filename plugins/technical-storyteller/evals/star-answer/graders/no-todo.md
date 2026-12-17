---
type: regex
pattern: "\\[TODO"
match: not_contains
target: { source: file, path: "answer.md" }
---
