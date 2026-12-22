---
name: migrate-in-stages
description: "Plans and runs large upgrades without a big-bang change: framework, language, library, API or database. Use for \"upgrade React\", \"migrate to X\" or \"let's switch databases\"."
---

# Migrate in stages

The system must work at every step and be able to roll back. Finish by deleting the old.

## 1. Reason and scope

Write down what is gained: security, support, a needed feature or cost. If there is no concrete benefit, recommend not migrating.

Check the current official documentation: supported versions, breaking changes and the recommended path. Review dependency compatibility and look for in-house patches, private APIs and parts without tests.

## 2. Choose the path

- **Version by version:** the default. Deprecation warnings guide the work.
- **Direct jump:** only with good test coverage and if the intermediate versions add nothing. Still read all the release notes.
- **Piece by piece:** when old and new can live side by side behind one boundary. Works for screens, services or modules.

Try the path on a throwaway branch to count and group the failures before promising a plan.

## 3. Code: dual compatibility

1. Add the new version to CI next to the current one, non-blocking at first.
2. Make the code work with both, in small PRs merged into the main branch.
3. Gather the differences in one place and mark each one for deletion.
4. Do not weaken or skip tests to move forward.
5. Once both pass, make CI block on both.

For mechanical changes, use a tool that edits the code's structure instead of search-and-replace on text.

## 4. APIs and clients

Add the new without removing the old, measure who uses the old, announce a date and remove it when usage hits zero. Mobile apps and external clients do not update on the same day.

## 5. Data: one kind at a time

1. Create the new structure without removing the old one.
2. Write to both. Define which one is the source of truth and what happens if one write fails.
3. Copy historical data in batches that can be resumed and repeated.
4. Compare counts and content, and fix the differences.
5. Switch reads gradually.
6. Stop writing to the old one only after a stable period.

Before touching real data, test restoring a backup and ask for approval. Deleting the old one always needs a separate approval.

## 6. Deploy

Move from development to a small group and then to everyone. At each step compare errors, latency, memory and business results. Define beforehand the limits that force a rollback, and rehearse that rollback.

## 7. Close out

Remove the old version from CI, the compatibility code, the flags and the patches no longer needed. A migration with temporary leftovers is not finished.

## Final answer

Current stage, what works on each version, evidence, risks, how to roll back, next PR and what is left to delete.
