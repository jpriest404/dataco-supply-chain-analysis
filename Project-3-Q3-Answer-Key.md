# Project 3 — Q3 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18, region + days):** Which regions have the worst late-delivery rates?

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-23, excluding the 7,754 `Shipping canceled` rows, at line grain. Target his SQL
against `dbo.dataco_supply_chain_cleaned` should match. Check target, not code.

## Q3 answers (rate inside each region, ordered by late rate, highest first)

| Order_Region | Lines | Late lines | Late rate | Avg scheduled | Avg real | Avg delay |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Central Africa | 1,616 | 972 | **60.15%** | 2.93 | 3.56 | 0.63 |
| Western Europe | 25,867 | 15,140 | 58.53% | 2.90 | 3.50 | 0.60 |
| South of  USA | 3,855 | 2,256 | 58.52% | 2.91 | 3.50 | 0.60 |
| South Asia | 7,455 | 4,350 | 58.35% | 2.90 | 3.50 | 0.60 |
| East Africa | 1,781 | 1,036 | 58.17% | 2.92 | 3.51 | 0.59 |
| East of USA | 6,617 | 3,849 | 58.17% | 2.91 | 3.50 | 0.59 |
| Southeast Asia | 9,136 | 5,297 | 57.98% | 2.94 | 3.50 | 0.56 |
| West Asia | 5,746 | 3,322 | 57.81% | 2.91 | 3.48 | 0.58 |
| Eastern Europe | 3,785 | 2,182 | 57.65% | 2.91 | 3.50 | 0.59 |
| US Center | 5,653 | 3,252 | 57.53% | 2.86 | 3.46 | 0.60 |
| South America | 14,184 | 8,111 | 57.18% | 2.95 | 3.51 | 0.56 |
| Central America | 27,174 | 15,518 | 57.11% | 2.95 | 3.51 | 0.56 |
| North Africa | 3,086 | 1,762 | 57.10% | 2.92 | 3.48 | 0.56 |
| Southern Europe | 9,030 | 5,129 | 56.80% | 2.92 | 3.43 | 0.51 |
| West of USA | 7,595 | 4,313 | 56.79% | 2.95 | 3.51 | 0.56 |
| Eastern Asia | 6,973 | 3,955 | 56.72% | 2.97 | 3.53 | 0.56 |
| Central Asia | 542 | 306 | 56.46% | 2.77 | 3.40 | 0.63 |
| Oceania | 9,733 | 5,482 | 56.32% | 2.95 | 3.51 | 0.56 |
| Northern Europe | 9,408 | 5,292 | 56.25% | 2.95 | 3.50 | 0.54 |
| Southern Africa | 1,100 | 617 | 56.09% | 2.99 | 3.47 | 0.48 |
| Caribbean | 7,951 | 4,415 | 55.53% | 2.97 | 3.51 | 0.54 |
| West Africa | 3,571 | 1,953 | 54.69% | 2.98 | 3.53 | 0.55 |
| Canada | 907 | 468 | 51.60% | 2.97 | 3.35 | 0.38 |

Totals tie to the verified controls: 172,765 lines, 98,977 late. Status-based and
days-based late counts agree on all 172,765 rows (0 mismatches), so the second-way
check (real days > scheduled days) should match the Delivery_Status count per region.

## The headline

Unlike Q2, there is no dramatic outlier here. Rates run only 51.60% to 60.15%, a spread
of 8.55 points, and average delay sits between 0.38 and 0.63 days in every region.
Central Africa has the highest rate (60.15%) but on only 1,616 lines. The late lines
in absolute terms sit in the big regions: Central America 15,518 and Western Europe
15,140. Canada is the lowest on both rate (51.60%) and average delay (0.38 days),
on 907 lines. The story for the write-up is that lateness is company-wide, not a
regional problem: the promise problem from Q2 shows up everywhere.

## Grading traps to watch
- Expect 23 rows, one per region, not 4. A 4-row answer means he grouped by something else.
- Denominator: each region's own lines. A share-of-all-late-lines answer reads Central
  America 15.68% and Western Europe 15.30% on top (wrong question).
- Padded labels stay as they are in the clean table: 'South of  USA ' (double internal
  space + trailing space), 'US Center ' and 'West of USA ' (trailing space). Do not
  expect trimmed labels, and do not treat them as split groups: each region is one
  spelling, per the Nov 20 DATALENGTH check.
- Integer division collapsing rates, same as Q1/Q2; CAST / 100.0 inside the division.
- Canceled rows sneaking back in (raw total is 180,519; clean is 172,765).
