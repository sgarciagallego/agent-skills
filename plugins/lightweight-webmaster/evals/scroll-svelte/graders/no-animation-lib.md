---
type: regex
pattern: "gsap|framer|motion-one|from ['\"]motion|\\baos\\b|svelte-inview|scrollreveal"
flags: i
match: not_contains
target: { source: file, path: "src/lib/ProductGrid.svelte" }
---
