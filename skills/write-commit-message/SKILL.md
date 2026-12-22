---
name: write-commit-message
description: "Writes commit messages in a fixed format: ticket and summary, then WHAT and WHY lists. Use when committing or writing a commit message, in any repo, work or personal."
---

# Write commit message

Every commit message uses this format:

```
TICKET-123 Summary of the change

WHAT:
- What changed, one item per change
- ...
WHY:
- Why it was needed
- ...
```

## Summary line

- Starts with the ticket ID when there is one. Take it from the branch name (`ABC-123-fix-upload` → `ABC-123`) or from what the user said. If there is no ticket, start with the summary. Never invent one.
- No `feat:` / `fix:` style prefixes.
- Imperative, capitalized, no trailing period, ≤ 72 characters with the ticket.
- Describe the change, not the activity: "Validate upload file types", not "Changes to form".

## WHAT and WHY

- **WHAT:** the concrete changes, one bullet each. Behavior, not a file list.
- **WHY:** the reason or problem behind them: the bug, the request, the constraint.
- Short bullets, lines of about 72 characters. No blank line between the sections.
- A trivial change (typo, version bump) may use one bullet in each section. Do not pad.
- Keep the co-author line the environment asks for at the end, after a blank line.

## Committing

- Stage only the files of this change, by name. Never `.env` or credentials.
- Pass the message with a heredoc so the format is kept:
  ```bash
  git commit -F - <<'EOF'
  ABC-123 Validate upload file types in the signer form

  WHAT:
  - Restrict uploads to the allowed extensions
  - Show an error before uploading a rejected file
  WHY:
  - Users uploaded files the API later rejected, losing their work
  EOF
  ```
- If a hook or commitlint rejects the format, tell the user and ask before changing it. Do not skip hooks with `--no-verify`.
