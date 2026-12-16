---
type: regex
pattern: "<form[^>]*method=[\"']post[\"'][^>]*|<form[^>]*action=[\"']/api/subscribe"
flags: i
target: { source: file, path: "src/components/Newsletter.astro" }
---
