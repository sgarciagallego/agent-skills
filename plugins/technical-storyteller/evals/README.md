# technical-storyteller evals

Cases for `claude plugin eval`. Each one runs with the plugin and without it, and the difference (Δ) is what the skills add. A case that scores 1.0 in both arms isn't measuring the skills, so a new grader should target something plain Claude gets wrong. Check a new grader against saved outputs from both arms before trusting it.

## Running

From the plugin folder:

```bash
claude plugin eval . --scaffold --allow-tools Write Edit --model sonnet
```

`--scaffold` is needed because some cases set up files with a script, and `--allow-tools Write Edit` because Write and Edit are gated: without the grant, cases that save a file can't, and score 0 in both arms. Pin `--model` so a model update isn't mistaken for a change in the skills. Anthropic's skill checklist asks for testing on Haiku, Sonnet and Opus, because a smaller model may need more detail and a larger one may be over-directed:

```bash
for model in haiku sonnet opus; do
	claude plugin eval . --scaffold --allow-tools Write Edit --model "$model" --output-dir "evals/results/$(date +%F)-$model"
done
```

A full run on one model takes about 40 agent runs. On a subscription that counts against your usage, so while working on one case, filter it with `--case <name>` and use `--runs 1` until the case behaves, then confirm at the default three runs. Single runs are noisy.

## Judges and references

`llm` graders vote PASS or FAIL three times with the judge model (Haiku by default). Haiku is noisy on long files such as tutorials and profiles; for a run you'll act on, add `--judge-model sonnet`. Where a case has a reference answer, it sits in the grader's criteria and the judge decides whether the run is at least as good on named points. Research on LLM judges finds that comparing against a good reference agrees with people more often than scoring against a rubric alone, and that judges favour model-written text unless the reference is human. So every reference here is written or approved by a person, not taken from a model run. Each one lives in its case's `graders/matches-reference.md`; edit it there.

## Human-written fixtures

Cases that need human writing (the false-positive review and the profile build) use public-domain posts from the 18F blog, written in 2015–2018, years before AI writing tools. As a work of the US government they're in the public domain, with a worldwide CC0 dedication. Quotations of third parties are removed, because the dedication doesn't cover them. Don't replace them with model-written text, which would defeat the test, or with anyone's personal writing: nothing in these evals should come from a real user of the plugin.
