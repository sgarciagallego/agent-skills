---
type: regex
pattern: "href=[\"']#[\\w-]+[\"'][^>]*>\\s*(skip|jump)"
flags: i
target: { source: file, path: "_includes/layouts/base.njk" }
---
