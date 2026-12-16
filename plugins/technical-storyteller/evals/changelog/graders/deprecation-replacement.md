---
type: regex
pattern: "--unit px[\\s\\S]*3\\.0|3\\.0[\\s\\S]*--unit px"
match: contains
target: { source: file, path: "CHANGELOG.md" }
---
