# rigor

Engineering skills that make AI agents prove their work instead of claiming it: verify on the real system, measure before optimizing, turn corrections into checks, migrate without a big bang.

## Skills

| Skill | Use it for |
|---|---|
| `plan-before-coding` | Turn a feature request into a short plan with a success check before writing code |
| `debug-from-reproduction` | Reproduce a bug first, rule out hypotheses with evidence, then fix the root cause |
| `verify-with-evidence` | Test a change on the real system and deliver evidence before calling it done |
| `harden-repo` ✋ | Audit a repo so agents and people write good code: structure, checks, tests |
| `correction-to-rule` | Turn a correction into a check that stops the mistake from coming back |
| `migrate-in-stages` | Upgrade a framework, language, library, API or database step by step |
| `optimize-with-measurement` | Fix slowness or resource use by measuring before and after |
| `prune-instructions` ✋ | Cut the cost of CLAUDE.md, AGENTS.md, rules and skills |
| `visual-qa` | Capture a UI at several sizes and hunt visual bugs |
| `review-large-pr` | Review a big PR by angles: scope, map, risk, tests, questions |
| `write-commit-message` | Write commit messages as ticket + summary with WHAT and WHY lists |
| `automate-loop` ✋ | Decide whether a repeated task should be automated, and design the smallest safe version |

Each skill is a plain `SKILL.md`. Claude loads it when your request matches its description, or you can call it directly, e.g. `/rigor:verify-with-evidence`. Skills marked ✋ are long audits, so they only run when you type them.

## Evals

[`evals/`](evals/) holds test cases for the skills: a prompt, a check that the right skill fired, and a rubric for the answer. Run them with and without the plugin to see what it changes:

```
claude plugin eval . --runs 3
```

## Install

### Claude Code

```
/plugin marketplace add santiagozuluaga/skills
/plugin install rigor@rigor
```

### Other agents

Copy the folders under [`skills/`](skills/) into your agent's skills directory (for example `~/.claude/skills/` or `.agents/skills/`).
