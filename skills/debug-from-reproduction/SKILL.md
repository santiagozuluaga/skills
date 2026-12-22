---
name: debug-from-reproduction
description: "Finds the root cause of a bug by reproducing it first and ruling out hypotheses with evidence. Use for \"it's broken\", \"this test started failing\", \"why does it crash\", an error or stack trace, or something that worked yesterday, even when the code is pasted and the cause looks obvious. Not for slowness (use optimize-with-measurement)."
---

# Debug from reproduction

A fix you cannot tie to a reproduced failure is a guess. Every line you ship should trace back to evidence.

## 1. Reproduce

- Make it fail on demand with the smallest command, request or test you can find. Note the exact output.
- Use the surface where it was reported: browser, API, CLI or data. A unit test that passes does not prove the bug is gone.
- If it will not reproduce, tighten the conditions: same version, same data, same order, concurrency, load. Add logs around the suspect area and read them while it runs.
- Ask the user only for what you cannot reach yourself, and say what you already tried.

Stop adding features or other changes until this bug is understood.

## 2. Find the cause

1. Write down 2 to 4 candidate causes.
2. For each one, name the observation that would rule it out, then make that observation. Logs, a debugger, a smaller input or `git bisect` beat reading code and guessing.
3. Pick the test that cuts the most possibilities first.
4. Stop when one cause survives and you can show the mechanism, not just a correlation.

If two fixes built on the same assumption have failed, test the assumption itself before trying a third.

## 3. Fix

1. Write a test that fails for the reason you found. If a test would be very costly, keep the reproduction command instead.
2. Make the smallest change that fixes the cause, not the symptom. Revert anything you added for a hypothesis that turned out wrong.
3. Check who else calls the code you changed.
4. Run the reproduction again on the same surface, then the test suite.

If the same kind of bug can come back elsewhere, use correction-to-rule. Before calling it done, use verify-with-evidence.

## Final answer

What was broken, the reproduction, the root cause with its evidence, the hypotheses ruled out, the fix, and the reproduction output failing before and passing after.
