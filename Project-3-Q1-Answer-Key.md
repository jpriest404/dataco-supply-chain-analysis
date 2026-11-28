# Project 3 — Q1 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18):** Overall lateness, actual vs scheduled shipping days.

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-20, excluding the 7,754 `Shipping canceled` rows, at line grain (one row =
one order line). This is the target his SQL against `dbo.dataco_supply_chain_cleaned`
should match. It is a check target, not code: the no-code rule stands, he writes the SQL.

## Population

- Clean lines: **172,765** (180,519 raw minus 7,754 canceled)
- Distinct orders in clean: **62,897** (raw had 65,752; 2,855 orders were entirely canceled lines)
- Status counts in clean: Late delivery **98,977**; Shipping on time **32,196**; Advance shipping **41,592**. Sum: 172,765.

## Q1 answers (line grain)

- Average real shipping days: **3.50** (3.4986)
- Average scheduled shipping days: **2.93** (2.9331)
- Average difference (real minus scheduled): **0.57 days** (0.5655)
- Median real days: **3**. Median scheduled days: **4**. Median difference: **1**.
- Real days range 0 to 6. Scheduled days range 0 to 4.
- Late lines: **98,977 of 172,765 = 57.29%**
- On time: 32,196 = 18.64%. Advance: 41,592 = 24.07%.
- Orders with at least one late line: **36,048 of 62,897 orders = 57.31%**

## How late the late ones are

- Average excess among late lines only: **1.62 days**
- Excess distribution (real minus scheduled, late lines only):
  1 day late: 57,957 lines; 2 days: 27,551; 3 days: 6,772; 4 days: 6,697.
  No late line exceeds 4 days, matching the Nov 18 agreement grid.

## Cross-checks his SQL should also pass

- Late-line count (98,977) must equal the `Delivery Status = 'Late delivery'` count
  and the SUM of `Late_delivery_risk` in the clean table: all three are the same fact.
- Clean sales $35,214,429.65 and clean SUM(line_profit) $3,812,621.30 (verified 2026-11-20)
  are the population baselines; Q1 uses no money, but any Q1 query that also sums
  Sales or profit must land on those.

## Traps already banked (Nov 18 session)

- AVG on the tinyint day columns truncates unless cast to FLOAT first.
- Late rate as a division collapses to 0/1 under integer division; cast first.
- Line grain vs order grain give different denominators (172,765 lines vs 62,897 orders);
  state which grain the answer uses. The 57.29% above is line grain.
- Canceled rows are excluded from every Q1 figure above.
