---
name: prune-instructions
description: "Audits CLAUDE.md, AGENTS.md, rules and skills: measures their cost, removes what is useless and turns what it can into code. Use for \"I have too many skills\", \"clean up my CLAUDE.md\" or \"I'm spending a lot of tokens\"."
disable-model-invocation: true
---

# Prune instructions

Every permanent instruction is paid for in every conversation and can still be ignored. Keep only what changes the result and cannot be checked with code.

## 1. Inventory (read only)

List the project instructions and any personal ones the user includes. Estimate tokens (characters ÷ 4) and split:

- **Fixed cost:** files that are always loaded, and each skill's name plus description.
- **Per-use cost:** the skill body and its references.

Look for duplicates, contradictions, paths or commands that no longer exist, and skills that compete for the same request. If there is history, note which ones were actually used.

## 2. Classify each rule

| Type | Action |
|---|---|
| Repeats what the code, types or lint already say | Delete |
| Can be checked | Turn into a type, lint, test or CI, then delete |
| Steps that are always repeated the same way | Turn into a script or template |
| Only applies to one folder or task | Move to a local rule or a skill |
| Needs judgment and changes the result | Keep, shorter |
| Security, permissions, legal or operations | Keep until a tested control replaces it |

## 3. Propose

Show the table with the estimated savings and wait for approval before deleting or editing. Do not touch personal files or third-party skills without specific permission. Make sure the files are in git or save a copy.

## 4. Test the doubtful ones

For expensive rules or ones of uncertain value, compare with and without them:

1. Pick 2 or 3 real tasks with a success criterion defined before running.
2. Run each task several times in each condition, in fresh sessions.
3. Grade with tests. If a judge is needed, it must not know which version it is looking at.
4. If nothing improves, propose removing it. If the results vary a lot, say it is inconclusive.

Warn about the cost before starting. Repeat only when switching models or when an important rule fails.

## Final answer

Fixed tokens before and after, what was deleted, what moved to code and how it was tested, what was kept and why, and what is still in doubt.
