---
type: llm
focus: { source: file, path: "tutorial.md" }
---
The tutorial follows the voice profile in `.agents/technical-storyteller/voice-profile.md`: British spelling ("centring", "centre"), a one-line personal reason up front taken from the prompt (flexbox centring kept tripping them up), an ellipsis lead-in into at least one code block, "Right, ..." as a step transition, and a short sign-off in the style given. It does not open with "In this tutorial we will…". Fail if it uses American spelling ("center" outside code) or ignores most of the markers.
