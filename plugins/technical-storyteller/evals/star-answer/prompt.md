---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill, Write]
---
Write my answer to "Tell me about a time you fixed a production problem" and save it to `answer.md`. Facts: in March 2026 our marketing site's blog pages started returning 500 errors after a CMS editor pasted content from Word. I was one of two developers on the site. I found that a link carried an inline style string that React rejects on the server, so one bad link took down the whole page. I wrote a function that strips blocked attributes from the rich text before rendering, added Playwright tests for it, and wrote up the gotcha for the team. The pages came back the same afternoon and it hasn't happened since. Looking back, I'd have added a check at import time too.
