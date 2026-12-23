#!/usr/bin/env bash
set -euo pipefail
mkdir -p reminders/templates tests
cat > README.md <<'J'
# reminders

Sends payment reminders by email. Run the tests with `python -m unittest`.
J
cat > reminders/__init__.py <<'J'
J
cat > reminders/schedule.py <<'J'
"""Decide which day a reminder goes out."""
from datetime import date, timedelta


def send_date(due: date, today: date) -> date:
    """Three days before the due date, or today if the payment is overdue."""
    return max(due - timedelta(days=3), today)
J
echo 'Hello {name}, your payment of {amount} is due on {due}.' > reminders/templates/reminder.txt
cat > tests/test_schedule.py <<'J'
import unittest
from datetime import date

from reminders.schedule import send_date


class SendDate(unittest.TestCase):
    def test_overdue_goes_out_today(self):
        self.assertEqual(send_date(date(2026, 3, 2), date(2026, 3, 5)), date(2026, 3, 5))
J
