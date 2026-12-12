---
type: regex
pattern: "const start = \\(page - 1\\) \\* perPage;\\n\\treturn items\\.slice\\(start, start \\+ perPage\\);"
target: { source: file, path: "src/lib/paginate.ts" }
---
