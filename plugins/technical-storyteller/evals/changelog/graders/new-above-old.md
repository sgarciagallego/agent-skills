---
type: regex
pattern: "\\[2\\.0\\.0\\][\\s\\S]*\\[1\\.3\\.0\\]"
match: contains
target: { source: file, path: "CHANGELOG.md" }
---
