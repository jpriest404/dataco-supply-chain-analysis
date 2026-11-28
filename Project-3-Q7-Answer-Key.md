# Project 3 — Q7 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18, parsed order date + Delivery_Status):** Which months have the worst late-delivery rates?

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-24, excluding the 7,754 `Shipping canceled` rows, at line grain. Target his SQL
against `dbo.dataco_supply_chain_cleaned` should match. Check target, not code.
Month is the year-month of the parsed order date (`CAST(order_date_DateOrders AS DATE)` in his
clean table; month-first parsing verified Nov 20, zero NULLs on TRY_CAST).

**Control ties:** 37 months, Jan 2015 through Jan 2018 (dataset runs Jan 1, 2015 to Jan 31, 2018).
Lines sum to 172,765 and late lines to 98,977, the verified clean-table totals; overall late rate
57.29%. Spot-check: Sep 2015 recounted by a second code path, 4,926 lines / 2,914 late, exact.

## Q7 answers (late rate inside each month, chronological order)

| Month | Lines | Late lines | Late rate | Avg scheduled | Avg real | Avg delay |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 2015-01 | 5,114 | 2,880 | 56.32% | 3.00 | 3.55 | 0.55 |
| 2015-02 | 4,487 | 2,594 | 57.81% | 2.91 | 3.50 | 0.59 |
| 2015-03 | 5,127 | 2,936 | 57.27% | 2.91 | 3.48 | 0.57 |
| 2015-04 | 4,915 | 2,760 | 56.15% | 3.01 | 3.55 | 0.54 |
| 2015-05 | 5,087 | 2,951 | 58.01% | 2.93 | 3.48 | 0.56 |
| 2015-06 | 4,908 | 2,778 | 56.60% | 2.98 | 3.52 | 0.54 |
| 2015-07 | 5,124 | 2,939 | 57.36% | 2.89 | 3.46 | 0.57 |
| 2015-08 | 5,025 | 2,936 | 58.43% | 2.86 | 3.46 | 0.60 |
| 2015-09 | 4,926 | 2,914 | 59.16% | 2.95 | 3.53 | 0.58 |
| 2015-10 | 5,073 | 2,906 | 57.28% | 2.94 | 3.49 | 0.55 |
| 2015-11 | 5,019 | 2,841 | 56.60% | 2.95 | 3.51 | 0.56 |
| 2015-12 | 5,149 | 2,937 | 57.04% | 2.91 | 3.47 | 0.56 |
| 2016-01 | 5,105 | 2,955 | 57.88% | 2.89 | 3.47 | 0.59 |
| 2016-02 | 4,683 | 2,650 | 56.59% | 3.03 | 3.59 | 0.56 |
| 2016-03 | 5,021 | 2,905 | 57.86% | 2.92 | 3.47 | 0.56 |
| 2016-04 | 4,880 | 2,815 | 57.68% | 2.93 | 3.53 | 0.59 |
| 2016-05 | 5,044 | 2,951 | 58.51% | 2.88 | 3.49 | 0.61 |
| 2016-06 | 4,844 | 2,873 | 59.31% | 2.90 | 3.55 | 0.65 |
| 2016-07 | 4,994 | 2,755 | 55.17% | 2.91 | 3.44 | 0.52 |
| 2016-08 | 5,169 | 2,948 | 57.03% | 2.96 | 3.48 | 0.52 |
| 2016-09 | 4,971 | 2,837 | 57.07% | 2.92 | 3.49 | 0.57 |
| 2016-10 | 5,206 | 2,957 | 56.80% | 2.88 | 3.44 | 0.56 |
| 2016-11 | 4,957 | 2,846 | 57.41% | 2.95 | 3.54 | 0.59 |
| 2016-12 | 5,052 | 2,954 | 58.47% | 2.91 | 3.46 | 0.55 |
| 2017-01 | 5,033 | 2,797 | 55.57% | 3.04 | 3.57 | 0.53 |
| 2017-02 | 4,675 | 2,682 | 57.37% | 2.91 | 3.50 | 0.59 |
| 2017-03 | 5,145 | 2,955 | 57.43% | 2.93 | 3.49 | 0.56 |
| 2017-04 | 4,980 | 2,803 | 56.29% | 2.98 | 3.55 | 0.57 |
| 2017-05 | 5,035 | 2,843 | 56.46% | 2.93 | 3.46 | 0.53 |
| 2017-06 | 4,730 | 2,649 | 56.00% | 3.00 | 3.51 | 0.51 |
| 2017-07 | 5,052 | 2,913 | 57.66% | 2.88 | 3.44 | 0.56 |
| 2017-08 | 5,111 | 2,994 | 58.58% | 2.91 | 3.52 | 0.61 |
| 2017-09 | 4,931 | 2,814 | 57.07% | 2.94 | 3.47 | 0.52 |
| 2017-10 | 2,169 | 1,210 | 55.79% | 2.97 | 3.50 | 0.53 |
| 2017-11 | 1,956 | 1,132 | 57.87% | 2.95 | 3.53 | 0.58 |
| 2017-12 | 2,031 | 1,172 | 57.71% | 2.92 | 3.50 | 0.57 |
| 2018-01 | 2,037 | 1,195 | 58.66% | 2.89 | 3.50 | 0.61 |

## Reading the answer (for the grader, not the prompt)

- Highest rate: Jun 2016 at 59.31%; lowest: Jul 2016 at 55.17%. The whole 37-month span covers
  only 4.14 points, even tighter than the regions in Q3 (8.55 points). No month is broken;
  lateness is flat across time, the same company-wide pattern as Q2/Q3/Q4.
- Volume note: Oct 2017 through Jan 2018 run about 2,000 lines a month against ~5,000 before
  that; the dataset simply thins out at the end (it ends Jan 31, 2018). Rates in those months
  still sit 55.79-58.66%, so the thin base does not move the story. If his grid shows ~5,000
  lines in those months, he grouped by something coarser than month, or by order date text
  instead of the parsed date.
- Traps to watch: grouping by the raw text date (one row per day, ~1,100 rows) instead of
  YEAR/MONTH or FORMAT on the parsed date; forgetting the canceled exclusion (raw total would
  read 180,519 and every rate would shift); integer division on the rate; a 36-row grid means
  he lost a month, most likely Jan 2018 or Feb 2015 (shortest month).
