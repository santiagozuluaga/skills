---
name: plan-before-coding
description: "Turns a feature or change request into a short plan with a success check before any code is written. Use for a new feature, a change that touches several files, \"how should we build X\", \"make a plan\" or a vague request. Not for one-line fixes, and not for upgrades or migrations (use migrate-in-stages)."
---

# Plan before coding

Most wasted agent work comes from building the wrong thing well. A plan is cheap to change; code is not.

## 1. Understand the request

- Restate the goal in one sentence, in terms of what a user or caller will be able to do.
- Read the code the change touches and how similar things are already done in the repo. Reuse that pattern.
- List what is unclear. Ask only questions whose answer changes the plan, and offer a default for each one. If a question can be settled by running something, run it instead of asking.

## 2. Define done

Before designing, write:

- **Success check:** a test, command or manual step that fails today and will pass when it is done.
- **Out of scope:** what you will not build, even if it is tempting.
- **Must not break:** neighboring flows, public APIs, data.

## 3. Design the smallest version

1. Name the data shape first: the types, tables or messages that change. Most bugs come from a fuzzy model.
2. Choose the smallest change that meets the success check. Prefer extending what exists over adding a new layer or dependency.
3. If there are two real options, compare them in a few lines and recommend one. If the choice is costly to undo, prototype both quickly.

## 4. Slice the work

Split it into steps that each leave the system working and can be checked on their own, usually one per commit or PR:

| Step | Change | How it is checked |
|---|---|---|

Order: data shape first, then logic, then interface. Put the riskiest step early.

## 5. Agree, then build

Show the plan and wait for approval when the change is large, crosses team boundaries or touches payments, permissions, data or infrastructure. For a small change, say the plan in a few lines and go on.

While building, follow the steps in order and run each check. If reality contradicts the plan, stop and update the plan before going on. Finish with verify-with-evidence.

## Final answer

Goal, success check, out of scope, chosen design and the option discarded, steps with their checks, and open questions with the default you chose.
