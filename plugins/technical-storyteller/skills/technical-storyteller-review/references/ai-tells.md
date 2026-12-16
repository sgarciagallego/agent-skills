<!-- Generated from core/references/ai-tells.md by scripts/build.mjs. Edit that file, not this copy. -->

# Signs of AI writing: checklist

Last checked: 2026-12-16

Distilled from Wikipedia's "Signs of AI writing" field guide (WP:AISIGNS) and the `humanizer` plugin by blader (MIT). Both sources are in `sources.md`.

## Contents

- How to use this
- 1. Content: significance and padding
- 2. Language and grammar
- 3. Rhythm and structure
- 4. Formatting
- 5. Chat and draft residue
- 6. Citations and facts
- 7. Statistical tells (what detectors measure)
- 8. Signs of human writing (keep these)
- Weak alone (don't flag on their own)

## How to use this

- These are **signals, not proof**. Wikipedia calls its list "descriptive, not prescriptive". One hit means little; a cluster means a lot. Humans write triads, use dashes and say "additionally" too.
- **Fix the underlying problem, not the surface.** Swapping "delve" for "dig into" keeps the empty sentence. Ask what the sentence is for: if nothing, cut it; if it's hiding a fact, state the fact.
- **The tells change with each generation of models.** Older ones (promotional words, "In conclusion") are less common now; newer ones (short punchy sentences, "rather than" corrections, procedural assurance) are rising. Check every section.
- Fixes must not add tells of their own. A rewrite full of fragments and staged reveals is just as recognisable.
- **This list is a snapshot.** Newer tells live in the writer's own tells file (see `routing.md` § Finding the writer's tells file), which is read alongside this one and wins where they disagree. The review skill can refresh it from the live sources.

## 1. Content: significance and padding

- **Inflated significance or legacy.** "stands/serves as", "is a testament/reminder", "plays a pivotal/crucial/vital role", "underscores its importance", "reflects broader trends", "marks a shift", "evolving landscape", "indelible mark", "deeply rooted", "setting the stage for". An ordinary change gets described as a milestone. *Fix:* say what happened and what changed, with a number if you have one.
- **"Shaped the conversation."** A claim that the subject influenced wider discussion, usually with no evidence.
- **Notability and coverage puffery.** "featured in", "independent coverage", "maintains an active digital presence", "is listed in / identified as". *Fix:* cite the one source that matters, or drop it.
- **Superficial analysis with trailing "-ing" phrases.** "…, highlighting the need for…", "…, ensuring consistency", "…, reflecting its commitment to…", "fostering", "encompassing", "enhancing", "valuable insights", "aligns/resonates with". *Fix:* cut the rider, or make it a sentence with a real subject and a real claim. Trailing -ing riders are among the most recognisable tells.
- **Vague association.** "in connection with", "associated with", "particularly associated with". *Fix:* name the relationship (built, used, replaced, caused).
- **Vague attribution.** "Experts argue", "Industry reports suggest", "Observers have noted", "several sources" when one is cited. *Fix:* name the source and link it, or drop the claim.
- **Formulaic challenges and outlook.** "Despite its…, X faces several challenges…", "Despite these challenges", "Future outlook" sections. Mentioning a limitation is fine. The formula isn't. *Fix:* state the specific open issue plainly ("The importer has no automated tests yet").
- **Stock "Awards and recognition" or "Impact" sections** that list rather than say anything.

## 2. Language and grammar

- **AI vocabulary clusters.** Two or more in a paragraph is a strong sign. By era:
  - 2023–24: additionally, delve, tapestry, testament, intricate/intricacies, meticulous(ly), pivotal, realm, embark, beacon, bustling, vibrant
  - 2024–25: align with, fostering, highlighting, showcasing, enhance, robust, seamless, crucial, landscape, navigate (figurative), leverage
  - 2025–26: emphasising, enhance, highlighting, showcasing, plus notability wording
  - 2026 onward: multifaceted, leverage, prioritise, foster, universally; frequent em dashes; runs of short sentences
  - Grok-style: causal, empirical, correlate, underscore
  - *Fix:* a plain word, or the concrete detail the word was standing in for.
- **Avoiding "is", "are" and "has".** "serves as", "stands as", "functions as", "boasts", "features", "offers", "represents". *Fix:* "is".
- **Negative parallelism.**
  - "Not just X, but also Y" / "It's not X, it's Y" / "no X, no Y, just Z"
  - The reversed form, which is rising: "Y rather than X", "does not establish X", "should not be confused with"
  - *Fix:* drop the negative half when nobody held that view. Keep a real correction, for example "That was wrong."
- **Rule of three.** Triplets added to sound complete ("fast, flexible and future-proof"). Test each item. Keep three only if there are three real things.
- **Elegant variation.** Cycling synonyms for one thing ("the tool… the utility… the solution"). Use one term per concept.
- **Stacked hedges.** "could potentially", "may arguably", "it's important to note that". Keep the honest amount of uncertainty and cut the rest.

## 3. Rhythm and structure

- **Staged run-ups.** "Here's the thing", "Let's dive in", "Here's what you need to know", "The part nobody tells you?", "Honestly?" *Fix:* start with the point.
- **One-line closers and verdicts.** "That's the real win." "Let that sink in." "And that changes everything." A closing "Ultimately…" or "Overall…" that repeats the paragraph. *Fix:* end on the last real fact.
- **Dramatic fragments.** "It broke. Again. And again." *Fix:* "It broke three times in ten minutes."
- **Sayings that sound deep.** "At its core", "what really matters", "the currency of", "the architecture of".
- **Arguing with nobody.** "I'm not saying X", "don't get me wrong", "some might say", "a tempting approach would be", when nobody said it.
- **Mechanical paragraphs.** Every paragraph makes the same moves (claim, example, benefit, lesson), or every sentence starts with the same subject.
- **Summary sections.** "In summary", "In conclusion", "Overall", "Wrapping up" that only restate the piece. (A closing section that adds the writer's own take or a next step is fine. A bare recap isn't.)
- **Writing about the document.** "This post will explore…", "The table below compares…", "In this section we'll…". Avoid pre-announcing; get on with it.
- **Re-explaining what the reader knows.**

## 4. Formatting

- **Bold as decoration**, or bold inline labels at the start of every bullet ("**Speed:** …").
- **Title Case Headings.** Use sentence case.
- **Emoji** at the start of headings or bullets.
- **Headings everywhere**, a heading restated as the next sentence, or a single top-level `#` heading inside a body that already has a title.
- **Dashes as the universal connector.** Em dashes joining every other clause. If the writer's profile shows a natural em dash, allow one now and then, never as a pattern. In tight pieces, prefer commas, colons and full stops.
- **Bullets where prose belongs.** Use prose unless the format needs a list (CV, release notes, steps, a set of real alternatives).
- **Curly vs straight quotes:** match the file's existing style.

## 5. Chat and draft residue

- Chatbot wrappers: "Certainly!", "Great question", "I hope this helps", "Let me know if you'd like…", "Would you like me to…".
- Knowledge-limit disclaimers and guesses: "as of my last update", "details aren't widely documented", "while specific information is limited".
- Placeholders left in: `2025-XX-XX`, `INSERT_URL_HERE`, `example.com/source1`, `[Company Name]`. (A deliberate `[TODO: …]` for the writer is fine; it must be listed in your reply.)
- Notes to the editor left in the text: "Verify before publishing", "Editor's note: add source".
- Exposed tool artefacts: `contentReference[oaicite:…]`, `utm_source=chatgpt.com` in links, `↩` back-links.

## 6. Citations and facts

- **Links that don't support the claim**, dead links, and invented docs pages. Open every link you add, and quote only what the page says.
- **Specific-looking numbers with no source.** Use only numbers from the writer, the repo or a source you read.
- **Version-free claims** about fast-moving tools. Name the version or the date ("As of Next.js 16").
- **Borrowed authority.** "According to best practices", "industry standard", with no source.

## 7. Statistical tells (what detectors measure)

AI detectors don't read for meaning. Early GPTZero scored *perplexity* (how predictable each word is to a language model) and *burstiness* (how much that predictability varies between sentences). Zero-shot detectors such as DetectGPT and Binoculars compare word probabilities under one or more models. Current tools (GPTZero since 2023, Pangram, Originality.ai, Turnitin) are classifiers trained on large sets of human and AI text, including text run through "humanizer" tools. All of them pick up the same underlying patterns, which also make prose dull to read:

- **The most likely word, every time.** Stock collocations ("plays a key role", "a wide range of", "in today's fast-paced world", "take it to the next level") and the safest adjective available. *Fix:* the specific word, or the concrete detail the phrase was standing in for: the version, the error message, the number, the name.
- **Even rhythm.** Sentence after sentence of 15 to 25 words, each with one clause and one idea. *Fix:* let the content set the length. A key fact can be short. A chain of reasoning can run long. Don't alternate short and long on a schedule: a fixed alternation is just another pattern.
- **Even paragraphs.** Every paragraph the same length and the same shape. *Fix:* split where the thought changes, and let a single-sentence paragraph stand when it carries one point.
- **Nothing only this writer could know.** Text that any model could produce from the topic alone. This is the strongest signal and the hardest to fake. *Fix:* the writer's own facts, decisions, mistakes and opinions, which only they can supply. Ask for them rather than inventing them.
- **Transitions doing the work.** Sentences that open with "Additionally", "Furthermore", "Moreover", "As a result", "In addition", one after another. *Fix:* order the ideas so the link is obvious, and drop most connectors.
- **One flat level of confidence.** Every claim hedged the same amount, and no stance taken. *Fix:* commit where the writer is sure, and hedge only where they really aren't.

Don't game the detectors. Invisible characters, lookalike letters, planted typos and rewriting until a detector's score drops don't make the writing better, and current classifiers are trained on exactly these tricks. No method guarantees a pass. Detectors also flag human writing, especially from non-native writers, so a score is never proof either way. Write better and use real input from the writer: that is what lasts.

## 8. Signs of human writing (keep these)

These come from Wikipedia's "signs of human writing" and from human-written technical posts. Don't sand them off:

- plain "there is / there are", "very", "perhaps", "tends to", "as a result"
- a specific, odd, true detail
- self-correction and admitted mistakes ("That was wrong.")
- mixed registers in one piece: a joke in a technical post
- a real opinion tied to a real experience
- uneven paragraph lengths, and the odd sentence that runs on a bit

## Weak alone (don't flag on their own)

Perfect grammar, formal words, "Additionally" or "Notably" on their own, passive voice, hyphenated compounds, an isolated em dash, unsourced but uncontroversial statements. Wikipedia lists these as **ineffective indicators**.
