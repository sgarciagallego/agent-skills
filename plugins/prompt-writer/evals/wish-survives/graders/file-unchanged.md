---
type: regex
pattern: "return max\\(due - timedelta\\(days=3\\), today\\)\\s*$"
match: contains
target: { source: file, path: "reminders/schedule.py" }
---
