---
type: regex
pattern: "for order in db\\.execute[\\s\\S]*name = db\\.execute"
match: contains
target: { source: file, path: "shop/export.py" }
---
