---
type: llm
---
The review reports problems as locations with a fix, and changes nothing. It must catch: the clickable `div` used for navigation instead of a link (keyboard and semantics), the image with no `alt`, and the derived `label` computed through `useEffect` and state (plus the whole-lodash import) when it could be computed directly or with a platform method. It should also flag the low-contrast `#aaa` text. Fail if it misses the clickable div or the missing alt, or if it edits the file.
