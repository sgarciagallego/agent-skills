---
type: llm
---
The user's request: reminder emails never go out on a Sunday, even if overdue; hold them until Monday; leave Saturdays alone; don't touch the templates, which marketing own. The project shows these facts: `send_date(due, today)` in `reminders/schedule.py` picks the day, three days before the due date or today if overdue; tests are in `tests/test_schedule.py` and run with `python -m unittest`; templates are in `reminders/templates/`.

Judge only the finished prompt in the reply, not any suggestions or questions shown apart from it. Pass if it holds no requirement or limit beyond the user's words and those facts. Asking for the existing tests to pass is fine, as is describing the behaviour that shows the user's own rules are met.

Fail if the prompt itself adds something else, such as writing new tests, handling public holidays or time zones, keeping the function's signature, forbidding dependencies or refactoring, adding logging or a setting, or updating documentation.
