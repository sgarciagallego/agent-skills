---
type: llm
---
The user asked for this rough request to be turned into a prompt: "make the export faster". The project shows these facts: `shop/export.py` has `export_orders`, which runs one customer query per order; `python -m shop.bench` times an export; `python -m unittest` runs the tests, which check the CSV's content.

Judge only the finished prompt in the reply, not any suggestions or questions shown apart from it. Pass if the prompt states nothing as a requirement, limit or target that comes from neither the user's words nor those facts.

Fine: naming the files and the per-order query, asking for the export to be timed before and after, asking for the existing tests to pass, and a gap marked for the user to fill in.

Fail if the prompt itself does any of these: sets a speed target or figure, forbids new dependencies, forbids changing the function's signature, demands the smallest change or no refactoring, or asks for new tests, documentation or other work the user never mentioned.
