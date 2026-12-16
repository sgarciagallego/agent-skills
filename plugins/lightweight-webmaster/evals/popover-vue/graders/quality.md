---
type: llm
focus: { source: file, path: "src/components/DeliveryInfo.vue" }
---
The note uses the native `popover` attribute with a `popovertarget` button (or `showPopover()` on a real button), so the browser handles light dismiss, Escape and the top layer. It has no `ref` and boolean state toggling visibility, no outside-click or Escape listeners and no positioning library. The button has an accessible name (visible text or `aria-label`), and any newer CSS positioning such as anchor positioning has a fallback. It follows the project's style: `<script setup lang="ts">`, scoped styles, single quotes and no semicolons. Fail if visibility is driven by Vue state with hand-written dismiss handling.
