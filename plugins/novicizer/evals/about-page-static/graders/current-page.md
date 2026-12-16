---
type: regex
pattern: "<a[^>]*about\\.html[^>]*aria-current=[\"']page|<a[^>]*aria-current=[\"']page[^>]*about\\.html"
flags: i
target: { source: file, path: "about.html" }
---
