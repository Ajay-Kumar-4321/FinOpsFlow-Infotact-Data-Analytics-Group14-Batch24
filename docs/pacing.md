# Pacing Protocol — never finish early, never break the streak

> Our team's operating discipline around two company rules:
> the **weekly cadence** rule and the **GitHub commit-day gates**.

## The two company rules

| Rule | Source | Consequence if broken |
|---|---|---|
| One implementation phase per week; completing a whole project in one week lowers the score | Project messages / Handbook §1 | Lower evaluation score |
| Mid review: commits on ≥10 distinct days in 14 days before review. Final review: ≥1 commit EVERY day for 20 days | Handbook §3.1, §4.3 | Stipend eligibility can be voided even above 45/70 |

The final gate counts **calendar days, not workdays**. A Sunday with no commit
is a permanent hole. The streak starts roughly **20 days before the final review**
(≈ mid-December) and covers the entire holiday season.

## Fence 1 — Weekly scope lock

Work only inside the current week's fence, from the project document:

| Week | Fence (only this) |
|---|---|
| W1 | Billing ingestion pipeline → Parquet; OLAP setup (DuckDB/ClickHouse) |
| W2 | FOCUS normalization → `EffectiveCost`; dbt SQL models by Day/Account/ServiceCategory |
| W3 | Unit-economics join (DAU); Superset dashboard scaffolding |
| W4 | Isolation-Forest anomaly detection + webhook; Sankey → Cost per Unit |

## Fence 2 — "Ahead of schedule" ladder (use instead of jumping ahead)

Finished this week's fence early? Spend the time in this order:

1. **Quality** of this week's work (tests, edge cases, reproducible runs)
2. **Documentation** (README, data dictionary, cleaning log)
3. **Viva prep** (explain your own commits out loud)
4. **Help a teammate** on their piece of *this* week
5. **Deeper benchmarks** of *this* week's deliverable

Never start next week's deliverable. If it is already coded, keep it unmerged
and do not demo it until its week.

## Fence 3 — Daily commit floor

Every member, every day (including rest days): one meaningful commit on your own
branch. Meaningful = code, docs, README, config, assets, notes. Options on quiet days:
documentation improvements, a data-quality note, a question log entry, a small refactor.

The pre-commit hook (installed with `scripts/install_git_hooks.sh`) mechanically
blocks the two invalid-commit types we can detect: empty commits and single-character changes.

## Weekly rhythm

| Day | Ritual |
|---|---|
| Mon | Read this week's fence; split tasks; each member picks items |
| Daily | ≥1 meaningful commit on own branch |
| Wed | Checkpoint: is the week on track? Lag report if not |
| Sat | Finish week's deliverable; TL reviews member branches |
| Sun | Weekly review (internship_os WEEKLY_STATUS); tag `w<N>-done` after TL merge |

## Verification

From the `internship_os/` root, against this repo:

```bash
python3 scripts/check_commit_gate.py --repo ../finopsflow --review mid
python3 scripts/check_commit_gate.py --repo ../finopsflow --review final
```

Commit daily and the gates take care of themselves.
