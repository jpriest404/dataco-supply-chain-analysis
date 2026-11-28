# Project 3 Executive Summary: DataCo Supply Chain Delivery Performance

**Prepared by:** John "Jack" Priest, MBA
**Data:** DataCo Smart Supply Chain (Mendeley Data), order lines from January 2015 to January 2018
**Scope:** 180,519 raw order lines reviewed; 172,765 shipped lines analyzed after excluding 7,754 canceled lines. Clean sales of $35,214,429.65 and clean profit of $3,812,621.30, reconciled to the raw file to the cent.
**Method:** The same eight business questions answered independently in SQL (SQL Server), Tableau, and Excel PivotTables, with every figure cross-verified across all three tools. A Python (pandas) pass is in progress to complete the four-method verification.

## The headline

**57.29% of shipped order lines arrive late, and the primary cause is the promise, not the shipping.**

Across 172,765 shipped lines, orders promise an average of 2.93 days and take 3.50, an average delay of 0.57 days. The natural assumption is that the operation ships slowly. The data says otherwise: actual shipping time barely changes across service levels, while the promised time collapses. Standard Class promises 4 days and delivers in 3.99. First Class promises 1 day and delivers in 2.00, which makes it late on **100.00% of its 26,513 lines**. The company is not failing to move freight. It is selling delivery promises its network cannot keep, then recording the predictable result as a late delivery.

## Key findings

**1. Lateness is a promise problem, not a speed problem.**
Real shipping days by mode: Standard Class 3.99, Second Class 3.99, First Class 2.00, Same Day 0.48. Promised days by mode: 4, 2, 1, and 0. Late rates follow the promise, not the performance: Standard 39.77% late, Same Day 47.93%, Second Class 79.83%, First Class 100.00%. The faster the promise, the worse the record, at nearly the same physical speed.

**2. First Class is a broken product.**
Every one of its 26,513 lines was late. A service level with a 100% failure rate is not an operations problem to coach; it is a pricing and promise decision to revisit. Either the promise window or the cutoff discipline has to change, because the current offer cannot be fulfilled.

**3. Lateness is company-wide, not regional.**
All 23 order regions fall inside an 8.55-point band, from Canada at 51.60% late to Central Africa at 60.15%. No region is well run while others fail; the pattern is systemic. The largest late-line volumes sit in the largest regions (Central America 15,518 late lines, Western Europe 15,140), so improvement work should follow volume, not the rate ranking.

**4. Late lines live where the sales volume lives.**
The top five categories by late volume (Cleats 13,496; Men's Footwear 12,121; Women's Apparel 11,476; Indoor/Outdoor Games 10,565; Fishing 9,516) account for about 58% of all 98,977 late lines, each at a late rate within half a point of the company average. No category is operationally broken. The highest late rate in the data, Golf Bags & Carts at 68.85%, rests on 61 lines and should not drive decisions.

**5. Late delivery costs a little on every line, and the lines are numerous.**
Average profit per line is $22.74 on time, $22.52 early, and $21.66 late. The gap of about $1.08 per late line is small in isolation; across 98,977 late lines it represents roughly $107,000 of profit difference against the on-time rate. Late lines still contribute the most total profit ($2,143,531.56 of $3,812,621.30) simply because they are the majority, which is itself the problem statement.

**6. There is no seasonal pattern to manage.**
Monthly late rates run from 56.70% (April) to 58.01% (August), a 1.31-point spread around the 57.29% average. January leads only in late-line count because it carries the most lines. Staffing or capacity plans built around a "late season" would be built on noise.

## Recommendations

1. **Reset the First Class promise.** Extend the promised window to a level the network demonstrably meets, or tighten order cutoffs so the 1-day promise is only sold when it can be kept. A 100% late rate is a customer-trust issue, not a rounding error.
2. **Reprice or re-promise Second Class.** At 79.83% late against a 2-day promise and a 3.99-day reality, the gap is structural. The promise and the operation need to meet, in one direction or the other.
3. **Leave Standard Class alone.** It promises 4 days, delivers in 3.99, and runs a slight negative average delay. It is the one service level priced honestly against performance.
4. **Direct improvement effort by volume.** Central America and Western Europe, and the five high-volume categories, are where late lines concentrate. A five-point late-rate improvement there moves the company number more than perfection in any small region.
5. **Report late rate with its base.** Every late-rate figure in management reporting should carry its line count, so small-base rates like Golf Bags & Carts (68.85% on 61 lines) are not mistaken for priorities.

## Data notes

Canceled lines (7,754) were excluded from all delivery analysis and the exclusion is documented wherever totals appear. Clean sales plus canceled sales equal the raw file total of $36,784,735.01 exactly. Three separate lateness signals in the source data (delivery status, a risk flag, and the scheduled-versus-real day comparison) were tested and proven to be the same fact recorded three ways, so definitions are consistent across every question. A suspected data-quality issue (trailing spaces in region, category, and product labels) was tested before cleaning and proven harmless: every label exists in exactly one spelling, so no grouping in any tool can split. The fix was documented as not applied, deliberately.

*Full question-by-question results, queries, and verification records are in the project folder. The Tableau workbook is published as "DataCo Project" on Tableau Public.*
