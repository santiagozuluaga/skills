---
name: verify-with-evidence
description: "Tests a change on the real system and delivers evidence before calling it done. Use when finishing a feature or a fix, before opening a PR, or for \"verify\", \"test it\" or \"does it really work?\". Not for reviewing how a UI looks (use visual-qa)."
---

# Verify with evidence

"It compiles" and "the tests pass" do not show that it works. Use the system the way its consumer would and keep proof that is easy to review.

## 1. Define what is being tested

Write down before testing:

- The result the user, the API client or the next process must see.
- 1 to 3 things that must never happen, for example charging twice.
- The neighboring flows the change could break.

If it does not match what was asked, clarify the intent before going on.

## 2. Choose how to test

| Project | How to use it | Evidence |
|---|---|---|
| Web | Automated browser | Screenshot or video, console, requests |
| API or service | Real requests to a local instance | Response, database state, logs |
| Mobile | Simulator or test device | Screenshot or video, logs |
| Desktop | Built app, with remote debugging if available | Screenshot, files created |
| CLI | Pseudo-terminal or tmux | Output, exit code, files |
| Data or ML | Full run with a varied sample | Counts, schema, comparison with expected |
| Library | Minimal project that installs and uses it | Example output |
| Infrastructure | Plan and test environment | Reviewed plan, real state |

Use what the repo already has first. If you repeat the same steps, save them as a small project command.

If the repo has a feature map, use it and update it. If it does not and the flows will be verified often, propose one: what exists, how to reach it and what proves it works.

## 3. Test

1. For a fix, reproduce the failure before the change.
2. Walk the main flow from start to finish.
3. Try to break it: empty, very large, odd characters, repeated, concurrent, no permissions, no network.
4. Check the side effects: rows, files, messages, charges.
5. Walk the neighboring flows.

Use test data and a local or staging environment. Do not verify in production without explicit permission. Stop only the processes you started.

Level up only if the risk justifies it: property-based tests if there are many possible inputs; a formal model if there is critical concurrency or synchronization.

## 4. Judge with other eyes

If the change is important and there are subagents, ask one that did not write the code to verify it. Give it the goal and how to start the system, not your conclusion. A finding counts if it can be reproduced.

## Final answer

- **Verdict:** `PASS`, `FAIL` or `INCONCLUSIVE`. Never present inconclusive as approved.
- **Evidence** for each point in step 1, with its location.
- **Not tested:** what was left out and why.
- If it fails, fix the cause and repeat step 3.
