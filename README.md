# DataCo Supply Chain Analysis: The Promise Problem

**Tools:** SQL Server (T-SQL), Tableau, Microsoft Excel, Python (pandas, Jupyter, Dash, Plotly)

![Q1 headline numbers: promised 2.93 days, actual 3.50, average delay 0.57, late rate 57.29%](dataco_q1.png)

Live dashboard: [DataCo Project on Tableau Public](https://public.tableau.com/app/profile/john.priest6272/viz/DataCoProject_17956426704390/About).

## Business problem

57.29% of shipped order lines in this dataset arrive late. This project answers eight questions to locate the cause: overall delivery performance, performance by shipping mode, by region, by product category, profit by delivery status, the products driving late volume, seasonality, and sales and profit by category and region.

## Headline finding

Lateness tracks the promised delivery time, not the actual shipping time. Standard Class promises 4 days and delivers in 3.99 (39.77% late). First Class promises 1 day and delivers in 2.00, and is late on 100.00% of its 26,513 lines. The operation moves freight at a consistent speed; the promises are what fail.

## The regional picture

![Q3 late rate by region: all 23 regions between 51.60% and 60.15%](dataco_q3.png)

Every region lands in the same narrow band, from Central Africa at 60.15% to Canada at 51.60%. No region is well run while others fail; the flat spectrum is the visual signature of a systemic problem, which is why the recommendations target promises and volume, not regional operations.

## Dataset

DataCo Smart Supply Chain, published on Mendeley Data (DOI 10.17632/8gx2fvg2k6.5). 180,519 order lines and 53 columns, order dates January 1, 2015 to January 31, 2018. The raw file is stored unmodified (download it from Mendeley Data; it is not committed here because of its size). Analysis runs on a cleaned table of 172,765 shipped lines; 7,754 canceled lines are excluded and the exclusion is documented in every total. Clean sales $35,214,429.65 and clean profit $3,812,621.30 reconcile to the raw file to the cent.

## Method

The same eight questions answered independently in SQL, Tableau, and Excel, with Python completing the pass. Each phase verifies the previous phases' totals before its own results are accepted. Data-quality decisions are documented in the executive summary, including one suspected defect (padded labels) that was tested and deliberately not cleaned.

## How to run

1. Download `dataco_supply_chain_raw.csv` from Mendeley Data (DOI 10.17632/8gx2fvg2k6.5) and load it into SQL Server as the raw table (Latin-1 encoding; several columns arrive as text by design).
2. Copy raw to a staging table, then build the cleaned table per the decisions documented in the executive summary (parse order dates, derive line profit as Order Item Total × Order Item Profit Ratio, exclude canceled lines).
3. Run `Project-3-Queries.sql` in order for Q1 to Q8.
4. Check totals against the control figures: 172,765 rows, sales $35,214,429.65, profit $3,812,621.30, late lines 98,977.
5. Tableau and Excel phases rebuild the same eight questions from the cleaned table export; the Python phase (notebook) does the same in pandas and finishes with a Dash dashboard.

## Key results

- Q1: promised 2.93 days, actual 3.50, average delay 0.57, 57.29% late (98,977 of 172,765).
- Q2: late rate by mode: First Class 100.00%, Second Class 79.83%, Same Day 47.93%, Standard Class 39.77%.
- Q3: all 23 regions between 51.60% and 60.15% late.
- Q4 and Q6: late volume concentrates in high-volume categories and products; the top nine products hold 86.5% of late lines.
- Q5: average profit per line $22.74 on time, $22.52 early, $21.66 late.
- Q7: no seasonality (monthly late rates within 1.31 points).
- Q8: top category-region cell, Fishing in Central America, $1,085,545.75 sales and $129,932.53 profit.

## Files

- `Project-3-Executive-Summary.md`: findings and recommendations in leadership-report form.
- `Project-3-Queries.sql`: the eight SQL questions.
- `DataCo-Excel-Analysis.xlsx`: the Excel phase workbook, the cleaned 172,765-line dataset plus PivotTables for Q1 to Q8 and the Q2, Q3, and Q7 charts.
- `Project-3-Q1-Answer-Key.md` through `Project-3-Q7-Answer-Key.md`: per-question answer keys, generated independently for verification (Q8 is covered in the executive summary).
