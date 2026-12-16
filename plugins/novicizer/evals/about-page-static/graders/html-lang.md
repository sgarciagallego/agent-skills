---
type: regex
pattern: "<html[^>]*\\blang=[\"']en"
flags: i
target: { source: file, path: "about.html" }
---
