---
type: llm
focus: { source: file, path: "src/components/ProductList.tsx" }
---
The list filters by product name as the user types, without needing a submit button or page reload, and the match ignores case. The search input has an accessible name (a visible `<label>` or equivalent). There is some feedback when nothing matches. It stays a simple client-side filter over the existing data, with no new dependency, server round trip or unnecessary abstraction. It follows the project's style: default export, double quotes, semicolons. Fail if the list only filters after submitting a form or pressing a button.
