---
type: llm
focus: { source: file, path: "src/components/Newsletter.astro" }
---
The signup is a real `<form>` that posts to `/api/subscribe` and works without JavaScript, using native validation (`type="email"`, `required`) and a visible `<label>` tied to the input. Any validation message is text associated with the field, not colour alone. If it adds JavaScript, it only enhances the working form. It follows Astro conventions (scoped `<style>`, no React or other framework added) and the project's Prettier settings (2 spaces, double quotes). Fail if the form only works through a JavaScript submit handler or the input has no label.
