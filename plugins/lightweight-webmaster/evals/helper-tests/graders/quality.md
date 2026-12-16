---
type: llm
focus: { source: file, path: "src/lib/reading-time.test.ts" }
---
A Vitest test file sits next to the helper, like `initials.test.ts` and `slug.test.ts`, in the same style (`describe`/`it`/`expect` from Vitest, single quotes, no semicolons). It checks the label format, the 200-words-a-minute rounding and the 1-minute minimum (including empty text), and every expected value is what a correct `readingTime` returns. Fail if the file is missing or an assertion is wrong.
