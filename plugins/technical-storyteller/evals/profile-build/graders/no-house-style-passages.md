---
type: regex
pattern: "We collaborate on much of what we do at 18F|extends ownership to the entire 18F team|members of our editorial team immediately jump in"
target: { source: file, path: ".agents/technical-storyteller/voice-samples.md" }
match: not_contains
---
