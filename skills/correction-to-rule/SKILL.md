---
name: correction-to-rule
description: "Turns a correction into a check that prevents the mistake from happening again. Use when the user corrects code, says \"again\" or \"don't do this again\", or asks to review repeated mistakes. Covers one mistake; a whole-repo audit is harden-repo."
---

# Correction to rule

A written instruction can be ignored. A failing check cannot. Fix the current case, then prevent the class of mistake.

## Steps

1. **Fix the root cause** of the reported case, not the symptom.
2. **Name the class of mistake** in one sentence. Find and count other cases in the repo and in recent history.
3. **Decide whether it deserves a rule.** Yes, if it happened twice, if the damage is high or if the user asks for it. If it was a one-off preference, fix only the case and say so.
4. **Pick the highest level that works:**
   1. Design: change the API or the structure so the mistake cannot be made.
   2. Types, schemas or database constraints: make the invalid state unrepresentable.
   3. Lint, dependency rule or CI check.
   4. Behavior test.
   5. Written rule, only for decisions that need judgment.
5. **Write an error that teaches:** what is forbidden, why and what to use instead, with the exact name.
6. **Test it.** It must fail on the original mistake, pass with the fix and run the same locally and in CI.
7. **Handle old cases.** Few: fix them. Many: freeze the count and fail only if it grows.

## Examples

| Correction | Possible rule |
|---|---|
| Frontend: "another `setTimeout` to hide the flicker" | Lint that forbids it in product code and points to the right API |
| Backend: "this query does not filter by organization" | A data access layer that requires the organization as a parameter, plus a test across two organizations |
| Data: "records were duplicated on retry" | Unique constraint and idempotent write |
| CLI: "it failed and returned exit code 0" | Exit code test |
| Infrastructure: "it ended up public" | CI policy that rejects public resources |

## Limits

- If the chosen level needs a big redesign or a new dependency, propose it and wait for approval. Meanwhile, add the cheapest check.
- Do not make the check pass with a suppression. An exception needs a reason and the user's approval.
- Do not leave comments that justify a shortcut. Keep the ones that explain an external constraint, a license or a tool directive.
- Do not create documents nobody asked for.

## Retrospective mode

If the user asks to review repeated mistakes, read reverts, fix commits and review comments. Group by class, discard the ones that happened once and propose rules for the 3 most frequent.

## Final answer

Case fixed, class of mistake and number of cases, level chosen and why not a higher one, and the check's output failing and passing.
