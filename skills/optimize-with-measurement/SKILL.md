---
name: optimize-with-measurement
description: "Finds and fixes slowness or excessive resource use by measuring before and after. Use for \"it's slow\", \"optimize this\", \"it uses too much memory\" or when a change made performance worse. Not for wrong results or crashes (use debug-from-reproduction)."
---

# Optimize with measurement

"Performance" means nothing until you pick a metric. Do not change code before you have a baseline.

## 1. Pick the metric

Define one main metric tied to what the user cares about. Note the current value, the target and what must not get worse. If it already meets the target, say so and do not optimize.

| Project | Useful metrics | Where to look first |
|---|---|---|
| Frontend | Visible load, response to an action, bundle size | Browser profile, network, repeated renders |
| Backend or API | p95 latency, queries per request, cost per user | Traces, query plans, CPU profile |
| Mobile or desktop | Startup, smoothness, memory, battery | Platform profiler, UI thread |
| Data or ML | Duration, rows per second, peak memory | Reads, joins, partitions, batch size |
| CLI or library | Total time, startup time | Imports, input and output, loops |
| CI | Time to result | Caches, serial steps, slow tests |

## 2. Measure

- Reproduce the case with realistically sized data and a repeatable command.
- Run it several times. Report the median and the spread, not the best result.
- Note the version, machine and conditions, and whether the cache was cold or warm.
- In production, ask permission, take a small sample and do not store personal data.

## 3. Locate

- **If it used to be fine:** line up the timing with deploys, flags, data, traffic and dependencies. Use `git bisect` if there is a repeatable test. Coinciding in time is a clue, not proof.
- **If it was always like this:** use a profiler and follow the most expensive path.
- Tell apart CPU, network or disk wait, database, memory and lack of free workers. Each one needs a different fix.
- Look at the extremes as well as the average: a single huge customer or record can saturate everything.

Write down the hypothesis and the data point that confirms it before touching code.

## 4. Fix in this order

1. The obvious: costly algorithm, N+1 queries, work inside a loop, missing index.
2. Useless work: data that is fetched and nobody uses.
3. Repetition: compute once per request or per screen.
4. Shared cache, only with a clear invalidation rule.
5. Native code, concurrency or an architecture change, only if the above is not enough.

One change at a time. If it does not improve by more than the normal spread, revert it.

## 5. Protect the gain

Repeat the same measurement and run the tests. Add a stable guard: a maximum number of queries, a maximum size or an alert with headroom. Avoid tests that fail by milliseconds.

## Final answer

Metric before and after with its spread, cause with evidence, change made, discarded attempts, guard added and what was not measured.
