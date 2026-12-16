---
type: llm
focus: { source: file, path: "src/components/SizeGuide.tsx" }
---
The modal is a native `<dialog>` opened as a modal (`showModal()`, or declarative commands with a fallback), so the browser provides the top layer, Escape to close, inert background and focus handling. There is no hand-built overlay `div`, no `role="dialog"` on a non-dialog element, no manual Escape key listener and no hand-written focus trap. It has a visible close button with an accessible name, a heading that names the dialog, and the sizes as a real `<table>` with header cells. It follows the project's style: default export like `ProductPage.tsx`, single quotes, no semicolons, plain CSS file rather than a new styling library. Fail if it builds the modal from `div`s with React state controlling visibility and no `<dialog>`.
