<!-- Generated from core/references/ai-tells.md by scripts/build.mjs. Edit that file, not this copy. -->

# Signs of AI writing: checklist

Last checked: 2026-12-17

Distilled from Wikipedia's "Signs of AI writing" field guide (WP:AISIGNS), the `humanizer` plugin by blader (MIT) and the blind study in its issue #229. All are in `sources.md`.

## Contents

- How to use this
- Strength
- 1. Staging and empty significance
- 2. Rhythm and shape
- 3. Language and grammar
- 4. Formatting
- 5. Chat and draft residue
- 6. Citations and facts
- 7. Statistical tells (what detectors measure)
- 8. Tells that rewriting adds
- 9. Signs of human writing (keep these)
- Weak alone (don't flag on their own)

## How to use this

- These are **signals, not proof**. Wikipedia calls its list "descriptive, not prescriptive". One hit means little; a cluster means a lot. Humans write triads, use dashes and say "additionally" too.
- **Fix the underlying problem, not the surface.** Swapping "delve" for "dig into" keeps the empty sentence. Ask what the sentence is for: if nothing, cut it; if it's hiding a fact, state the fact.
- **Check the shape as well as the words.** Removing tell words is the easy half. A blind study of a humanizer's rewrites found AI vocabulary dropped to zero while even rhythm and aphoristic closers went up (§ 8). Every section matters.
- **The tells change with each generation of models.** Older ones (promotional words, "In conclusion") are less common now; newer ones (runs of short sentences, "rather than" corrections, procedural assurance) are rising.
- **This list is a snapshot.** Newer tells live in the writer's own tells file (see `routing.md` § Finding the writer's tells file), which is read alongside this one and wins where they disagree. The review skill can refresh it from the live sources.

## Strength

Each tell is marked **strong** or **medium**. Report findings in this order: strong tells first, then clusters of medium ones, then a single medium one only if it matters to the piece. Tells under "Weak alone" are never findings on their own.

- **Strong:** readers notice it on its own, and it almost always marks an empty or generated sentence.
- **Medium:** common in human writing too. It counts when it clusters, repeats on a pattern, or sits in a piece that has strong tells.

## 1. Staging and empty significance

- **strong · Negative parallelism.** "Not just X, but also Y", "It's not X, it's Y", "X wasn't just A", "no X, no Y, just Z". The reversed form is rising: "Y rather than X", "does not establish X", "should not be confused with". *Fix:* drop the negative half when nobody held that view. Keep a real correction, for example "I was wrong about the cause."
- **strong · Inflated significance or legacy.** "stands/serves as", "is a testament/reminder", "plays a pivotal/crucial/vital role", "underscores its importance", "reflects broader trends", "marks a shift", "evolving landscape", "indelible mark", "deeply rooted", "setting the stage for", "shaped the conversation", "valuable insights", "resonates with". An ordinary change gets described as a milestone. *Fix:* say what happened and what changed, with a number if you have one.
- **strong · Trailing "-ing" riders.** "…, highlighting the need for…", "…, ensuring consistency", "…, reflecting its commitment to…", "fostering", "encompassing", "enhancing". Also procedural assurance tacked on: "ensuring", "preserving", "maintaining". *Fix:* cut the rider, or make it a sentence with a real subject and a real claim.
- **strong · Staged run-ups.** "Here's the thing", "Let's dive in", "Here's what you need to know", "The part nobody tells you?", "Honestly?" *Fix:* start with the point.
- **strong · One-line closers and verdicts.** "That's the real win." "Let that sink in." "And that changes everything." A closing "Ultimately…" or "Overall…" that repeats the paragraph. *Fix:* end on the last real fact.
- **strong · Invented stakes.** A sentence that raises the stakes with a fact nobody gave: "The whole business runs on this page", "Every minute of downtime cost us". *Fix:* use the writer's stakes or none. See `writing-rules.md` § Always.
- **medium · Sayings that sound deep.** "At its core", "what really matters", "the currency of", "the architecture of".
- **medium · Arguing with nobody.** "I'm not saying X", "don't get me wrong", "some might say", "a tempting approach would be", when nobody said it.
- **medium · Formulaic challenges and outlook.** "Despite its…, X faces several challenges…", "Future outlook" sections. Mentioning a limitation is fine. The formula isn't. *Fix:* state the specific open issue plainly ("The importer has no automated tests yet").
- **medium · Vague association and attribution.** "in connection with", "associated with", "Experts argue", "Industry reports suggest", "several sources" when one is cited. *Fix:* name the relationship (built, used, replaced, caused) or the source.
- **medium · Notability puffery.** "featured in", "independent coverage", "maintains an active digital presence", stock "Awards" or "Impact" sections that list rather than say anything.

## 2. Rhythm and shape

These are the tells a word swap never fixes, and the ones rewriting makes worse (§ 8).

- **strong · Even beat.** Sentence after sentence of similar length, each with one clause and one idea, so the piece ticks like a metronome. A fixed short-long alternation is the same tell. *Fix:* let the content set the length. A key fact can be four words; a chain of reasoning can run to thirty. Read it aloud and listen for the tick.
- **strong · Mechanical paragraphs.** Every paragraph the same length and the same moves (claim, example, benefit, lesson), or every sentence starting with the same subject. *Fix:* split where the thought changes; let a one-sentence paragraph stand when it carries one point.
- **strong · Dramatic fragments.** "It broke. Again. And again." Runs of short punchy sentences for effect. *Fix:* "It broke three times in ten minutes."
- **strong · Forced triads.** Triplets added to sound complete ("fast, flexible and future-proof"), and numbered "three parts: First… Second… Third…" when the writer gave a plain list of steps. *Fix:* test each item. Keep three only if there are three real things, and number them only if order matters.
- **medium · Same shape as the writer's other pieces.** Headings, openers and closers repeated across files, or the profile's "patterns to watch". *Fix:* vary the structure between pieces.
- **medium · Summary sections.** "In summary", "In conclusion", "Wrapping up" that only restate the piece. A close that adds the writer's own take or a next step is fine.
- **medium · Writing about the document.** "This post will explore…", "The table below compares…", "In this section we'll…". *Fix:* get on with it.
- **medium · Re-explaining what the reader knows.**

## 3. Language and grammar

- **medium · AI vocabulary clusters.** Two or more in a paragraph is a strong sign; one alone is weak. The words shift with each model generation:
  - 2023–24: additionally, delve, tapestry, testament, intricate/intricacies, meticulous(ly), pivotal, realm, embark, beacon, bustling, vibrant
  - 2024–26: align with, fostering, highlighting, showcasing, emphasising, enhance, robust, seamless, crucial, landscape, navigate (figurative), leverage, plus notability wording
  - 2026 onward: multifaceted, prioritise, universally
  - Grok-style: causal, empirical, correlate, underscore
  - *Fix:* a plain word, or the concrete detail the word was standing in for.
- **medium · Avoiding "is", "are" and "has".** "serves as", "stands as", "functions as", "boasts", "features", "offers", "represents". *Fix:* "is".
- **medium · Elegant variation.** Cycling synonyms for one thing ("the tool… the utility… the solution"). Use one term per concept.
- **medium · Stacked hedges.** "could potentially", "may arguably", "it's important to note that". Keep the honest amount of uncertainty and cut the rest.
- **medium · Transitions doing the work.** Sentences that open with "Additionally", "Furthermore", "Moreover", "In addition", one after another. *Fix:* order the ideas so the link is obvious, and drop most connectors.

## 4. Formatting

- **strong · Emoji** at the start of headings or bullets.
- **medium · Dashes as the universal connector.** Em dashes joining every other clause. If the writer's profile records a rate, stay at or under it. In tight pieces, prefer commas, colons and full stops.
- **medium · Bold as decoration**, or bold inline labels at the start of every bullet ("**Speed:** …").
- **medium · Bullets where prose belongs.** Use prose unless the format needs a list (CV, release notes, steps, a set of real alternatives).
- **medium · Headings everywhere**, a heading restated as the next sentence, or a single top-level `#` heading inside a body that already has a title.
- **medium · Title Case Headings.** Use sentence case.
- Curly vs straight quotes: match the file's existing style.

## 5. Chat and draft residue

All strong:

- Chatbot wrappers: "Certainly!", "Great question", "I hope this helps", "Let me know if you'd like…", "Would you like me to…".
- Knowledge-limit disclaimers and guesses: "as of my last update", "details aren't widely documented", "while specific information is limited".
- Placeholders left in: `2025-XX-XX`, `INSERT_URL_HERE`, `example.com/source1`, `[Company Name]`. (A deliberate `[TODO: …]` for the writer is fine; it must be listed in your reply.)
- Notes to the editor left in the text: "Verify before publishing", "Editor's note: add source".
- Exposed tool artefacts: `contentReference[oaicite:…]`, `utm_source=chatgpt.com` in links, `↩` back-links.

## 6. Citations and facts

- **strong · Links that don't support the claim**, dead links, and invented docs pages. Open every link you add, and quote only what the page says.
- **strong · Specific-looking numbers with no source.** Use only numbers from the writer, the repo or a source you read.
- **medium · Version-free claims** about fast-moving tools. Name the version or the date ("As of Django 5.1").
- **medium · Borrowed authority.** "According to best practices", "industry standard", with no source.

## 7. Statistical tells (what detectors measure)

AI detectors don't read for meaning. Early GPTZero scored *perplexity* (how predictable each word is to a language model) and *burstiness* (how much that predictability varies between sentences). Zero-shot detectors such as DetectGPT and Binoculars compare word probabilities under one or more models. Current tools (GPTZero since 2023, Pangram, Originality.ai, Turnitin) are classifiers trained on large sets of human and AI text, including text run through "humanizer" tools. All of them pick up the same underlying patterns, which also make prose dull to read:

- **The most likely word, every time.** Stock collocations ("plays a key role", "a wide range of", "take it to the next level") and the safest adjective available. *Fix:* the specific word, or the concrete detail the phrase was standing in for: the version, the error message, the number, the name.
- **Even rhythm and even paragraphs.** See § 2.
- **Nothing only this writer could know.** Text that any model could produce from the topic alone. This is the strongest signal and the hardest to fake. *Fix:* the writer's own facts, decisions, mistakes and opinions, which only they can supply. Ask for them rather than inventing them.
- **One flat level of confidence.** Every claim hedged the same amount, and no stance taken. *Fix:* commit where the writer is sure, and hedge only where they really aren't.

Don't game the detectors. Invisible characters, lookalike letters, planted typos and rewriting until a detector's score drops don't make the writing better, and current classifiers are trained on exactly these tricks. In the humanizer blind study, rewrites won 16 of 16 quality comparisons and still moved detection only from 100% to about 98%. Detectors also flag human writing, especially from non-native writers, so a score is never proof either way. Write better and use real input from the writer: that is what lasts.

## 8. Tells that rewriting adds

Fixing tells creates new ones. In the humanizer blind study (issue #229), a rewrite pass took judge-cited AI vocabulary from 70 to 0, but even beat went from 60 to 101 and aphoristic closers from 38 to 61. Subtracting tells leaves prose that is evenly well-shaped, and that evenness is a tell. After any rewrite, look for:

- the even beat and mechanical paragraphs from § 2, which a rewrite tends to produce
- a fresh aphoristic closer where a flabby sentence was cut
- new fragments and staged reveals standing in for the cut phrases
- "rather than" corrections replacing a not-X-but-Y
- the writer's own odd, specific sentences smoothed into generic ones (compare with § 9)

## 9. Signs of human writing (keep these)

These come from Wikipedia's "signs of human writing" and from human-written technical posts. Don't sand them off:

- plain "there is / there are", "very", "perhaps", "tends to", "as a result"
- a specific, odd, true detail
- self-correction and admitted mistakes ("I was wrong about the cause.")
- mixed registers in one piece: a joke in a technical post
- a real opinion tied to a real experience
- uneven paragraph lengths, and the odd sentence that runs on a bit
- words from the vocabulary lists used once, plainly, by a writer who used them before models did (a 2024 human post can say "ensure" and "showcase")

## Weak alone (don't flag on their own)

Perfect grammar, formal words, "Additionally" or "Notably" on their own, passive voice, hyphenated compounds, an isolated em dash, a single word from the vocabulary lists, unsourced but uncontroversial statements. Wikipedia lists these as **ineffective indicators**.
