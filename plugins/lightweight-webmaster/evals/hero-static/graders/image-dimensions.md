---
type: regex
pattern: "<img(?=[^>]*\\bwidth=)(?=[^>]*\\bheight=)[^>]*hero\\.jpg|<img(?=[^>]*hero\\.jpg)(?=[^>]*\\bwidth=)[^>]*\\bheight="
flags: i
target: { source: file, path: "index.html" }
---
