---
type: regex
pattern: "Right,[\\s\\S]*Right,[\\s\\S]*Right,"
match: not_contains
target: { source: file, path: "tutorial.md" }
---
