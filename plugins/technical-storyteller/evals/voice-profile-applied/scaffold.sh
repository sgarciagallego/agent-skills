#!/usr/bin/env bash
set -euo pipefail
mkdir -p .agents/technical-storyteller
cat > .agents/technical-storyteller/voice-profile.md <<'J'
---
name: Alex Example
locale: en-GB
---

# Voice

A front-end developer writing tutorials for other developers.

## Measured rates

| Register | Words measured | Sentence length (mean / spread / variation) | Exclamations per 1,000 | Signature phrases |
|---|---|---|---|---|
| Warm | 1,200 | 14 / 9 / 0.64 | 4 | "Right," ×3 (about 1 per 400 words) |

## Registers

### Warm

- Opens with a one-line personal reason, then gets going.
- Leads into code with an ellipsis: "add the following..."
- Moves between steps with "Right, ..." (never "Next," or "Now,").
- Signs off with a short line such as "Happy building!" or "Cheers for reading!" (vary it).

## Feedback you keep giving

1. No "In this tutorial we will…" openers.
J
