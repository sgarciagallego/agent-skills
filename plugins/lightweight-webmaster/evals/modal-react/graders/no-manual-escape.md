---
type: regex
pattern: "keydown|onKeyDown|key\\s*===?\\s*['\"]Escape"
match: not_contains
target: { source: file, path: "src/components/SizeGuide.tsx" }
---
