# Project 3 — Q5 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18, days or Delivery_Status + calculated line profit):**
Do late orders earn less profit than on-time ones?

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-23, excluding the 7,754 `Shipping canceled` rows, at line grain, line profit =
Order_Item_Total × Order_Item_Profit_Ratio. Total profit ties to the verified clean-table
baseline: $3,812,621.30 over 172,765 lines.

## Q5 answers (profit by Delivery_Status)

| Delivery_Status | Lines | Total line profit | Avg profit per line | Sales | Margin |
| --- | ---: | ---: | ---: | ---: | ---: |
| Shipping on time | 32,196 | $732,240.24 | **$22.74** | $6,570,026.50 | 11.15% |
| Advance shipping | 41,592 | $936,849.49 | $22.52 | $8,518,007.89 | 11.00% |
| Late delivery | 98,977 | $2,143,531.56 | **$21.66** | $20,126,395.27 | 10.65% |

Late vs not-late (on time + advance combined): avg profit per line $21.66 vs $22.62,
a gap of about $0.96 per line (roughly 4%); margin 10.65% vs about 11.1%.

## The headline

Yes, late lines earn less, but the gap is small: about a dollar less profit per line and
half a point of margin. Late lines still produce the most total profit ($2.14M of the
$3.81M) simply because they are the majority of lines. The honest read is a modest
per-line penalty, not a profit collapse, and at line grain this is association, not
proof that lateness causes the lower profit (product and mode mix sit underneath both).

## Grading traps to watch
- Totals alone mislead: the late group is the biggest, so it wins every total. The fair
  comparison is average profit per line (or margin).
- Profit must come from line_profit (the proven recipe), never an order-grain column.
- Expect 3 rows if grouped by Delivery_Status, or 2 if he buckets late vs not late;
  either is acceptable if the per-line comparison is there.
