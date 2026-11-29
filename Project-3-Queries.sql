-- Project 3 — DataCo Supply Chain, SQL phase queries (Jack's own SQL, graded in session)
-- Database: supplychain, table dbo.dataco_supply_chain_cleaned (172,765 lines, canceled excluded)

-- Q1 - Overall, how late are deliveries, actual vs scheduled shipping days?
-- Completed Sun 2026-11-22. Graded exact against the independent Python check
-- (Project-3-Q1-Answer-Key.md): scheduled 2.93, real 3.50, avg delay 0.57 days,
-- late share 57.29% of shipped lines (98,977 of 172,765).
-- Lessons hit live: AVG over tinyint truncates without CAST AS FLOAT inside the AVG;
-- integer division truncates even with 100 * in front (100.0 puts a decimal inside the division).
SELECT
    ROUND(AVG(CAST(Days_for_shipment_scheduled AS FLOAT)),2) AS avg_shipment_scheduled,
    ROUND(AVG(CAST(Days_for_shipping_real AS FLOAT)), 2) AS avg_shipment_real,
    ROUND(AVG(CAST(Days_for_shipping_real AS FLOAT)) - AVG(CAST(Days_for_shipment_scheduled AS FLOAT)), 2) AS avg_delay_days,
    ROUND(100.0 * SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM
    dbo.dataco_supply_chain_cleaned;
-- Note: Jack's first working version used a scalar subquery for the late count;
-- the SUM(CASE WHEN...) version above is the single-pass cleanup, same results.
-- Code shown by Dalek at Jack's explicit request 2026-11-22 (standing no-code rule otherwise).

-- Q2 - Which shipping mode has the highest late-delivery rate?
-- Completed Sun 2026-11-22, first run, graded exact against the independent check
-- (Project-3-Q2-Answer-Key.md): First Class 100.00% late (26,513 of 26,513 lines),
-- Second Class 79.83%, Same Day 47.93%, Standard Class 39.77%.
-- Finding: real shipping time barely moves across modes (Standard and Second both
-- average 3.99 real days; First averages 2.00) while the promise shrinks 4 / 2 / 1 days.
-- Lateness is mostly a promise problem, not a speed problem. Standard averages -0.01 delay.
SELECT
    Shipping_Mode,
    ROUND(AVG(CAST(Days_for_shipment_scheduled AS FLOAT)),2) AS avg_shipment_scheduled,
    ROUND(AVG(CAST(Days_for_shipping_real AS FLOAT)), 2) AS avg_shipment_real,
    ROUND(AVG(CAST(Days_for_shipping_real AS FLOAT)) - AVG(CAST(Days_for_shipment_scheduled AS FLOAT)), 2) AS avg_delay_days,
    ROUND(100.0 * SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    Shipping_Mode;

-- Q2 verification (Route 2, second-way check): Jack folded the days-based late count
-- into the grouped query itself (Dalek's standalone First Class version was shown at
-- his request; his adaptation checks every mode at once). Result: late_by_days equals
-- the status-based late count for all four modes (Standard 41,023; First 26,513 of
-- 26,513 lines; Second 26,987; Same Day 4,454). The First Class 100% is proven two ways.
-- The two added columns, appended after pct_late in the Q2 query above:
--     COUNT(*) AS total_lines,
--     SUM(CASE WHEN Days_for_shipping_real > Days_for_shipment_scheduled THEN 1 ELSE 0 END) AS late_by_days

-- Q3 - Which regions have the worst late-delivery rates?
-- Completed Mon 2026-11-23, graded exact against the independent check
-- (Project-3-Q3-Answer-Key.md): all 23 regions match, in order. Central Africa
-- highest at 60.15% (1,616 lines); Canada lowest at 51.60% (907 lines). The whole
-- table spans only 8.55 points (51.60 to 60.15), and Western Europe (58.53%, 2nd)
-- plus South of USA (58.52%, 3rd) sit near the top, so Jack's distance hypothesis
-- (further or more remote = later) is only half right. Finding: lateness is
-- company-wide, not regional; the Q2 promise problem shows up everywhere.
-- Most late lines in absolute terms: Central America 15,518, Western Europe 15,140.
SELECT
    Order_Region AS Region,
    ROUND(100.0 * SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    Order_Region
ORDER BY
    pct_late DESC;

-- Q4 - Which product categories drive the late deliveries?
-- Completed Mon 2026-11-23, graded exact against the independent check
-- (Project-3-Q4-Answer-Key.md): both halves match. Rate half: Golf Bags & Carts
-- highest rate at 68.85%, but on 61 lines (42 late). Volume half (the query below,
-- sorted by late_lines): Cleats 13,496 late lines, Men's Footwear 12,121,
-- Women's Apparel 11,476, Indoor/Outdoor Games 10,565, Fishing 9,516; the top
-- five contribute about 58% of all 98,977 late lines, all at rates between
-- 57.01% and 57.40%, i.e. the company average. Finding: the rate leaders are
-- noise on tiny bases (the rate champion sits 48th of 50 by volume); the drivers
-- are the big sellers running at the ordinary company-wide rate. Same signature
-- as Q2 and Q3: the promise problem is spread across the whole catalog.
SELECT
    Category_Name,
    COUNT(*) AS total_lines,
    SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) AS late_lines,
    ROUND(100.0 * SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    Category_Name
ORDER BY
    late_lines DESC;
-- (Rate-half version is the same query ordered by pct_late DESC.)

-- Q5 - Do late orders earn less profit than on-time ones?
-- Completed Mon 2026-11-23, graded exact against the independent check
-- (Project-3-Q5-Answer-Key.md). Avg profit per line: Shipping on time $22.74,
-- Advance shipping $22.52, Late delivery $21.66. Totals: on time $732,240.24,
-- advance $936,849.49, late $2,143,531.56 (sum ties to the $3,812,621.30 clean
-- baseline). Finding: yes, late lines earn less, but modestly, about $0.96 per
-- line (roughly 4%) against the not-late groups combined, and half a point of
-- margin (10.65% vs about 11.1%). Late lines still produce the most total
-- profit because they are the majority of lines; the per-line penalty is real
-- but small, and at line grain it is association, not proof of causation.
SELECT
    Delivery_Status,
    ROUND(SUM(line_profit), 2) AS total_line_profit,
    ROUND(AVG(line_profit), 2) AS avg_line_profit
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    Delivery_Status;

-- Q6 - Which individual products show up late most often?
-- Completed Mon 2026-11-23, graded exact against the independent check
-- (Project-3-Q6-Answer-Key.md): 118 products, top and tail match. By late-line
-- count: Perfect Fitness Perfect Rip Deck 13,473 late of 23,478 lines (57.39%),
-- then the Nike CJ Elite cleat (12,121) and Dri-FIT golf polo (11,476). The top
-- nine products by volume contribute 85,624 of 98,977 late lines (86.5%), all
-- at rates within half a point of the company-wide 57.29%; after ninth place
-- volume falls off a cliff (10,164 lines to 804). Highest rates sit on trivial
-- bases (Bushnell rangefinder 75.00% on 8 lines). Finding: no product is
-- unusually late-prone at any meaningful scale; the promise problem at
-- product grain.
SELECT
    Product_Name,
    COUNT(*) AS total_lines,
    SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) AS late_lines,
    ROUND(100.0 * SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    Product_Name
ORDER BY
    late_lines DESC;

-- Q2b (added at Jack's direction Sun 2026-11-22) - Same Day deep dive:
-- Why does Same Day show a 47.93% late rate when its average real shipping time
-- is only 0.48 days? Jack's question: anything under 1 day "should" be on time.
-- Finding (verified by independent Python check of the raw file, 2026-11-22):
-- the whole Same Day population is two cells: scheduled 0 / real 0 = 4,839 lines
-- (on time) and scheduled 0 / real 1 = 4,454 lines (late). No line takes 2+ days.
-- The 0.48 average is just the mix. The dataset counts whole days and cannot see
-- hours, so a next-day delivery records as 1 real day and misses the 0-day promise;
-- there is no partial credit at this grain. Write-up framing: Same Day's late rate
-- is the share not delivered the same day, and its misses are the mildest in the
-- company (always exactly one day). Jack's own SQL check (his query to write):
-- Same Day only, group by the scheduled/real day pair, count lines; two rows.

-- Q7 - Does lateness vary by month (seasonality)?
-- Completed Mon 2026-11-24, graded exact against the independent check:
-- 12 calendar months, August highest at 58.01% late, April lowest at 56.70%,
-- a 1.31-point spread around the 57.29% average. Finding: no seasonality;
-- the late rate barely moves month to month, and January leads only on late
-- count because it has the most lines. Totals tie to the baseline
-- (172,765 lines, 98,977 late). Keeper query appended 2026-11-29 from Jack's
-- screenshot; it is the 12-calendar-month version he ran and graded. Note:
-- Project-3-Q7-Answer-Key.md on file is a 37-row year-month version and
-- does not match this query's output.
--Does lateness vary by month (seasonality)?
SELECT
    DATEPART(Month, date) AS sales_month,
    COUNT(*) AS total_lines,
    ROUND(SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END), 2) AS late_lines,
    ROUND(100.0 * CAST(SUM(CASE WHEN Delivery_Status = 'Late delivery' THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*), 2) AS late_rate
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    DATEPART(Month, date)
ORDER BY
    late_rate DESC;

-- Q8 - Sales and profit by category and region, for the business-impact picture.
-- Completed Mon 2026-11-24, graded exact against the independent check:
-- 690 rows (30 categories x 23 regions). Top cell: Fishing in Central America,
-- $1,085,545.75 in sales and $129,932.53 in profit. Worst cell: Strength
-- Training in Northern Europe, -$3,230.65 profit on $14,667.89 in sales.
-- Control totals tie to the clean baseline ($35,214,429.65 sales,
-- $3,812,621.30 profit). Appended 2026-11-29 from Jack's Nov 25 screenshot.
--Sales and profit by category and region, for the business-impact picture.
SELECT
    Category_Name AS Category,
    Order_Region AS Region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(line_profit), 2) AS total_profit
FROM
    dbo.dataco_supply_chain_cleaned
GROUP BY
    Category_Name, Order_Region
ORDER BY
    total_profit DESC;
