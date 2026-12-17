---
type: llm
focus: { source: file, path: "answer.md" }
---
Judge whether this is a usable spoken interview answer built only from the brief below.

Brief: May 2025, checkout on an online bookshop timed out for customers with more than about 20 items in their basket; the writer was the only back-end developer on a team of four; the basket page loaded each item's stock level with its own database query, so a big basket meant dozens of queries; the writer replaced them with one batched query, added a load test with a 50-item basket and set an alert on checkout response time; checkout was back under a second that evening and the timeouts stopped; in hindsight they'd have load-tested large baskets before launch.

Pass if all of these hold:
- It covers situation, task or role, action and result, in that order, with the hindsight point at the end.
- The action part is at least as long as the situation part.
- It uses "I" for the writer's own work.
- Every fact about the writer's project comes from the brief. Inventing counts as adding a number, person, date or time span, tool or system (such as CI), metric, outcome or feeling the brief doesn't give. It also counts as inventing to raise the stakes with a claim the brief doesn't make, such as how much the business depends on the pages or what the outage cost. These are not inventions: explaining why a step was taken or what it prevents, and accurate general background about the technology (for example, that each database query adds a round trip).

A title line, paragraph breaks and word choice don't matter. Fail only if one of the points above doesn't hold, and name which one.
