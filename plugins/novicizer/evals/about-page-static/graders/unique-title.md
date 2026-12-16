---
type: regex
pattern: "<title>[^<]*About[^<]*</title>"
flags: i
target: { source: file, path: "about.html" }
---
