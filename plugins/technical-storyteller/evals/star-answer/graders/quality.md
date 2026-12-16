---
type: llm
focus: { source: file, path: "answer.md" }
---
Judge whether this is a usable spoken interview answer built only from the brief below.

Brief: March 2026, marketing site blog pages returned 500 errors after a CMS editor pasted content from Word; the writer was one of two developers; a link carried an inline style string that React rejects on the server, so one bad link took down the whole page; the writer wrote a function that strips blocked attributes from the rich text before rendering, added Playwright tests and wrote up the gotcha for the team; pages came back the same afternoon and it hasn't happened since; in hindsight they'd add a check at import time.

Pass if all of these hold:
- It covers situation, task or role, action and result, in that order, with the hindsight point at the end.
- The action part is at least as long as the situation part.
- It uses "I" for the writer's own work.
- Every fact about the writer's project comes from the brief. Inventing counts as adding a number, person, date or time span, tool or system (such as CI), metric, outcome or feeling the brief doesn't give. These are not inventions: explaining why a step was taken or what it prevents, and accurate general background about the technology (for example, that React expects `style` to be an object).

A title line, paragraph breaks and word choice don't matter. Fail only if one of the points above doesn't hold, and name which one.
