#!/usr/bin/env bash
# A/B test: runs each task with and without the plugin on a clean worktree of your repo,
# then runs the task's check command and records pass/fail, cost, turns, time and diff size.
#
# usage: scripts/ab-test.sh <repo> <tasks.tsv> [runs] [plugin-dir]
# tasks.tsv: one task per line, tab separated: id <TAB> base-commit <TAB> check-command <TAB> prompt
# env: ALLOWED_TOOLS (default below), BUDGET_USD per run (default 3), MODEL (optional)
set -euo pipefail

repo=$(realpath "$1")
tasks=$(realpath "$2")
runs=${3:-3}
plugin=$(realpath "${4:-$(dirname "$0")/..}")
allowed=${ALLOWED_TOOLS:-"Read Edit Write Glob Grep Bash"}
budget=${BUDGET_USD:-3}
out=${OUT_DIR:-$PWD/ab-results}
mkdir -p "$out"
csv=$out/results.csv
echo "task,arm,run,passed,cost_usd,turns,seconds,diff_lines" > "$csv"

while IFS=$'\t' read -r id base check prompt; do
  [[ -z "$id" || "$id" == \#* ]] && continue
  for run in $(seq "$runs"); do
    for arm in with without; do
      wt=$(mktemp -d)
      git -C "$repo" worktree add -q --detach "$wt" "$base"
      flags=(--output-format json --max-budget-usd "$budget" --allowedTools $allowed)
      [[ -n "${MODEL:-}" ]] && flags+=(--model "$MODEL")
      [[ $arm == with ]] && flags+=(--plugin-dir "$plugin")
      log=$out/$id-$arm-$run.json
      (cd "$wt" && claude -p "$prompt" "${flags[@]}" > "$log" 2> "$log.err") || true

      # diff size before the check, so files the check adds (e.g. a hidden test) don't count
      git -C "$wt" add -A
      diff_lines=$(git -C "$wt" diff --cached --numstat | awk '{s+=$1+$2} END {print s+0}')
      if (cd "$wt" && bash -c "$check") > "$out/$id-$arm-$run.check.log" 2>&1; then passed=1; else passed=0; fi

      read -r cost turns secs < <(python3 -I -c '
import json, sys
try: d = json.load(open(sys.argv[1]))
except Exception: d = {}
print(d.get("total_cost_usd", 0), d.get("num_turns", 0), round(d.get("duration_ms", 0) / 1000))
' "$log")
      echo "$id,$arm,$run,$passed,$cost,$turns,$secs,$diff_lines" >> "$csv"
      echo "$id run $run [$arm]: passed=$passed cost=\$$cost turns=$turns ${secs}s diff=$diff_lines"
      git -C "$repo" worktree remove --force "$wt"
    done
  done
done < "$tasks"

python3 -I - "$csv" <<'EOF'
import csv, sys
from collections import defaultdict
rows = list(csv.DictReader(open(sys.argv[1])))
agg = defaultdict(list)
for r in rows: agg[r["arm"]].append(r)
print(f"\n{'arm':8} {'runs':>4} {'pass%':>6} {'cost$':>7} {'turns':>6} {'secs':>6} {'diff':>6}")
for arm in ("with", "without"):
    rs = agg.get(arm, [])
    if not rs: continue
    avg = lambda k: sum(float(r[k]) for r in rs) / len(rs)
    print(f"{arm:8} {len(rs):>4} {100*avg('passed'):>5.0f}% {avg('cost_usd'):>7.2f} {avg('turns'):>6.1f} {avg('seconds'):>6.0f} {avg('diff_lines'):>6.0f}")
EOF
