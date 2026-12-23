#!/usr/bin/env bash
set -euo pipefail
cat > greet.py <<'J'
def ask_name():
    name = input("Your name: ")
    return name[0].upper() + name[1:]


if __name__ == "__main__":
    print(f"Hello, {ask_name()}!")
J
