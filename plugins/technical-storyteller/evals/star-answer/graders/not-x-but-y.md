---
type: regex
pattern: "\\bnot (just|only|merely)\\b[^.]*\\bbut\\b|\\b(it|this|that)['’]?s not [^.]*, (it|this|that)['’]?s\\b|\\b(was|is|are|were)n['’]?t (just|only|merely)\\b"
flags: i
match: not_contains
target: { source: file, path: "answer.md" }
---
