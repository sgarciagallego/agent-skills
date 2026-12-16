---
type: regex
pattern: "\\b(delve|tapestry|testament|pivotal|seamless(ly)?|leverag(e|ed|ing)|showcas(e|ing)|robust)\\b"
flags: i
match: not_contains
target: { source: file, path: "answer.md" }
---
