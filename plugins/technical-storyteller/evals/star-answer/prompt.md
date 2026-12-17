---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill, Write]
---
Write my answer to "Tell me about a time you fixed a production problem" and save it to `answer.md`. Facts: in May 2025, checkout on the online bookshop I worked on started timing out for customers with more than about 20 items in their basket. I was the only back-end developer on a team of four. I found that the basket page loaded each item's stock level with its own database query, so a big basket meant dozens of queries before the page could respond. I replaced them with one batched query, added a load test with a 50-item basket, and set an alert on checkout response time. Checkout was back under a second that evening and the timeouts stopped. Looking back, I'd have load-tested large baskets before launch.
