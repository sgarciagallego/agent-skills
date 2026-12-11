<!-- Generated from core/references/review.md by scripts/build.mjs. Edit that file, not this copy. -->

# Review

Applies to reviewing existing code against the project's conventions and the plugin's principles. Report first; change nothing until the user picks what to fix.

## Contents
- Before reviewing
- What to check
- How to report

## Before reviewing

Discover the project's conventions (`references/discover.md`) and the framework version (`references/research.md`), so findings are judged against this project, not a general taste.

## What to check

- **Conventions:** does the code match the project's own config, instructions and surrounding patterns?
- **Rule of Least Power:** could anything render earlier (build or server instead of client), or use HTML or CSS instead of JavaScript?
- **Accessibility:** semantic elements, keyboard use, visible focus, labels and errors, text alternatives, contrast, reduced motion, against the current WCAG at AA.
- **Lightweight:** dependencies the platform could replace, barrel imports, code shipped to the client that doesn't need to be there, lazy loading that costs more than it saves.
- **Security:** secrets, server-side validation, headers.
- **Platform support:** newer features without a fallback, checked against Baseline.

## How to report

- Say which mode applied and what was discovered (framework and version, tools).
- List only problems, each as `file:line`, what's wrong, the source it breaks (the project's config, a WCAG criterion, the framework docs), and a suggested fix.
- Group them under the headings above, most serious first. One line for what already looks right.
- Say which checks couldn't be run.
