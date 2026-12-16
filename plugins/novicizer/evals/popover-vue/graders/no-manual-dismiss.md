---
type: regex
pattern: "addEventListener\\(\\s*['\"](click|pointerdown|mousedown|keydown)|@keydown|@keyup|onClickOutside|click-?outside"
flags: i
match: not_contains
target: { source: file, path: "src/components/DeliveryInfo.vue" }
---
