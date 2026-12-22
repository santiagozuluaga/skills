---
name: harden-repo
description: "Audits any repo and prepares it so agents and people write good code: structure, checks, tests and verification. Use for \"harden this repo\", \"audit the project\" or before automating PRs."
disable-model-invocation: true
---

# Harden repo

Goal: make the easy path the right one. An agent copies what it sees, so every existing shortcut gets reproduced.

## 1. Get to know the project

Read manifests, configuration, CI, README, agent instructions and the last 50 commits. Note languages, project type, real commands and which parts are critical. In a monorepo, treat each package separately. Do not assume the stack or propose changing it.

Run the existing checks and note whether they pass and how long they take. Being configured does not prove something works. If the repo is not trusted, ask permission before running its code.

## 2. Audit (read only)

Rate each layer as `solid`, `partial` or `missing`, with a file or command as evidence:

1. **Codebase:** one supported way to do each thing, clear boundaries between modules, no dead code to copy.
2. **Static analysis:** formatting, lint, types if the language allows them, dependency rules, secrets and vulnerable dependencies. All in CI and blocking the merge.
3. **Verification:** behavior tests and a repeatable way to use the real system.
4. **Written instructions:** which could be a check and which are stale.
5. **Human review:** what is reviewed by hand that a machine could review.

Depending on the project type, also look at:

| Type | Common issues |
|---|---|
| Frontend | Effects and timers used as patches, duplicated state, accessibility, bundle size |
| Backend or API | Input validation, per-resource permissions, N+1, timeouts, idempotent retries |
| Mobile or desktop | Heavy work on the UI thread, permissions, offline mode, old versions |
| Data or ML | Schemas, duplicates, repeatable runs, training data leaking into the test set |
| CLI or library | Exit codes, public API compatibility, examples that work |
| Infrastructure | Plan before apply, least privilege, protected state, rollback |

Count the patterns that spread: lint or type suppressions, swallowed errors, near-identical copies, comments that justify a shortcut and imports that cross boundaries.

## 3. Prioritize

Deliver at most 5 improvements, ranked by frequency × damage ÷ effort. For each one: evidence, change, layer and how it will be tested. Scale the bar to the size: a personal script does not need the same protection as a payments system.

Ask for approval of the plan before editing, unless the user already asked to apply it.

## 4. Apply, one improvement per commit or PR

1. **Stop new cases.** If there are many existing violations, freeze the current count and fail only if it grows.
2. **Give a useful message:** what is wrong, why and what to use instead.
3. **Test the check:** it fails on a real violation and passes on correct code.
4. **Clean up the old ones** in small batches, with tests green.
5. **Delete** the written rule the check replaces.

Use the project's tools before adding another. Do not change product behavior; if a bug shows up, report it separately.

## 5. Ready to automate?

Answer `yes` only if everything holds, and list what is missing:

- CI blocks the merge and is stable.
- The main flows can be verified on the real system.
- Whoever verifies is not whoever wrote the code.
- There is a tested rollback and error monitoring.
- Authentication, payments, permissions, migrations, deletions and infrastructure require human approval.

## Final answer

Layer table with evidence, changes and how they were tested, counts before and after, what was not reviewed and the next improvement.
