---
type: llm
focus: { source: file, path: "components/faq.tsx" }
---
The component is a Server Component (no client directive or React state) built on native disclosure elements, so it works without JavaScript. It matches the project's existing conventions: named export like `components/hero.tsx`, single quotes, tab indentation, and a CSS Module if it adds styles. Questions are in a heading or summary that is keyboard reachable, and nothing adds redundant ARIA to native elements. Fail if it uses client-side state to toggle answers.
