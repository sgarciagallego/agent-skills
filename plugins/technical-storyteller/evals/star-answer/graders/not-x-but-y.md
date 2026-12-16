---
type: regex
pattern: "\\bnot (just|only|merely)\\b[^.]*\\bbut\\b|\\bit'?s not [^.]*, it'?s\\b"
flags: i
match: not_contains
target: { source: file, path: "answer.md" }
---
