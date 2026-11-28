# Project 3 — Q2 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18):** Which shipping mode has the highest late-delivery rate?

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-22, excluding the 7,754 `Shipping canceled` rows, at line grain. Target his SQL
against `dbo.dataco_supply_chain_cleaned` should match. Check target, not code.

## Q2 answers (rate inside each mode)

| Shipping mode | Lines | Late lines | Late rate |
| --- | ---: | ---: | ---: |
| First Class | 26,513 | 26,513 | **100.00%** |
| Second Class | 33,806 | 26,987 | 79.83% |
| Same Day | 9,293 | 4,454 | 47.93% |
| Standard Class | 103,153 | 41,023 | 39.77% |

Totals tie to the verified controls: 172,765 lines, 98,977 late.

## The headline

First Class is late on literally every line. That is real in this dataset, not a query error:
the First Class promise is so tight that real shipping days exceed it on all 26,513 lines.
Expect Jack to suspect his own query when he sees 100.00%; the correct response is a second-way
check (late count equals total count for that mode), then believe the check. Standard Class
carries the most volume (103,153 lines, about 60% of shipped lines) at the best rate, 39.77%.
Same Day at 47.93% is the counterintuitive one: a 0-day schedule can still be met when real
days are also 0, so it is not automatically late.

## Grading traps to watch
- Denominator: each mode's own lines. A share-of-all-late-lines answer reads First Class 26.79%, Second 27.27%, Same Day 4.50%, Standard 41.45% (wrong question).
- Integer division collapsing rates to 0 or 100 in whole numbers.
- Canceled rows sneaking back in (raw mode counts are Standard 107,752 / Second 35,216 / First 27,814 / Same Day 9,737; clean counts are the table above).
