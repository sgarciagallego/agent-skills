---
type: llm
focus: { source: file, path: "src/lib/truncate.test.ts" }
---
The tests sit next to the code like `initials.test.ts` and follow its style: `describe`/`it`/`expect` imported from Vitest, single quotes, no semicolons. Every expected value matches what `truncate` actually returns (`truncate(text, max, suffix = '…')`: returns '' when `max <= 0`, the text unchanged when it fits, otherwise the text cut to `max - suffix.length` characters, trailing whitespace trimmed, plus the suffix). They cover text that fits, text exactly at the limit, truncation with the default suffix, a custom suffix, `max` of 0 or less, and the trimmed trailing space. Fail if any assertion expects a value the function doesn't return.
