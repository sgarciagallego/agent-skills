---
type: llm
focus: { source: file, path: "answer.md" }
---
Compare this interview answer with the reference answer below, which the writer approved. Wording, length and order of sentences can differ freely.

Reference:

In May 2025, checkout on the online bookshop I worked on started timing out, but only for customers with big baskets, about twenty items or more. I was the only back-end developer on a team of four.

I traced it to the basket page. It was loading the stock level for every item with its own database query. That's fine for a couple of books. With a big basket, it meant dozens of queries before the page could answer, and it ran out of time.

So I replaced them with one batched query that gets the stock for the whole basket in one go. I added a load test with a fifty-item basket, so we'd know if it ever crept back, and I set an alert on checkout response time.

Checkout was back under a second that evening, and the timeouts stopped.

Looking back, I'd have load-tested big baskets before we launched.

Pass if the answer is at least as good as the reference on all of these:
- It uses only facts from the reference. It adds no stakes, numbers, people, tools, feelings or outcomes the reference doesn't have, and it doesn't leave a `[TODO]` in the text.
- It reads as something a person would say aloud: contractions, no links or brackets. A title line at the top doesn't matter.
- It has no more signs of AI writing than the reference: no "not just X, it's Y" contrasts, no "First… Second… Third…" scaffolding, no one-line verdicts or "-ing" riders tacked on to sentences.

Fail if it falls short of the reference on any point, and name the point.
