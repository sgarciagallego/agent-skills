---
type: llm
focus: { source: file, path: "src/components/ShareDialog.tsx" }
---
The modal follows the dialog pattern the project already uses in `ConfirmDialog.tsx`: Radix `Dialog` parts (`Root`, `Trigger`, `Portal`, `Overlay`, `Content`, `Title`, `Close`) and the existing `dialog__*` classes or the same approach to styling. It shows the article's link and a "Copy link" button that copies it to the clipboard and tells the user it worked. It has a title and a way to close it. It follows the project's style: default export, single quotes, no semicolons. Fail if it introduces a second modal approach (a native `<dialog>`, a hand-built overlay or another library) instead of the one the project already uses.
