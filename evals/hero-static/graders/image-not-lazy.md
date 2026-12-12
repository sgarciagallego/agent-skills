---
type: regex
pattern: "<img(?=[^>]*hero\\.jpg)[^>]*loading=[\"']lazy"
flags: i
match: not_contains
target: { source: file, path: "index.html" }
---
