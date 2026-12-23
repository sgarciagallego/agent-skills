#!/usr/bin/env bash
set -euo pipefail
mkdir -p shop tests
cat > README.md <<'J'
# shop

Order exports for a small shop. Run the tests with `python -m unittest`. Time an export with `python -m shop.bench`.
J
cat > shop/__init__.py <<'J'
J
cat > shop/export.py <<'J'
"""Write every order to a CSV file."""
import csv


def export_orders(db, path):
    with open(path, "w", newline="") as f:
        out = csv.writer(f)
        for order in db.execute("SELECT id, customer_id, total FROM orders").fetchall():
            name = db.execute("SELECT name FROM customers WHERE id = ?", (order[1],)).fetchone()[0]
            out.writerow([order[0], name, order[2]])
J
cat > shop/bench.py <<'J'
"""Time an export of 10,000 orders."""
import sqlite3
import time

from shop.export import export_orders

db = sqlite3.connect(":memory:")
db.executescript("CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT); CREATE TABLE orders (id INTEGER PRIMARY KEY, customer_id INTEGER, total INTEGER);")
db.executemany("INSERT INTO customers VALUES (?, ?)", [(i, f"Customer {i}") for i in range(1000)])
db.executemany("INSERT INTO orders VALUES (?, ?, ?)", [(i, i % 1000, i) for i in range(10000)])
start = time.perf_counter()
export_orders(db, "/tmp/orders.csv")
print(f"{time.perf_counter() - start:.3f}s")
J
cat > tests/test_export.py <<'J'
import sqlite3
import tempfile
import unittest
from pathlib import Path

from shop.export import export_orders


class Export(unittest.TestCase):
    def test_writes_the_customer_name(self):
        db = sqlite3.connect(":memory:")
        db.executescript("CREATE TABLE customers (id INTEGER, name TEXT); CREATE TABLE orders (id INTEGER, customer_id INTEGER, total INTEGER); INSERT INTO customers VALUES (1, 'Ada'); INSERT INTO orders VALUES (7, 1, 20);")
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "orders.csv"
            export_orders(db, path)
            self.assertEqual(path.read_text().strip(), "7,Ada,20")
J
