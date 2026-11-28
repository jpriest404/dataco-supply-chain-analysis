# Project 3 — Q6 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18, Product_Name + Delivery_Status):**
Which individual products show up late most often?

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-23, excluding the 7,754 `Shipping canceled` rows, at line grain. Controls tie out:
118 products, 172,765 lines, 98,977 late.

## By late lines (the "most often" answer)

| Product_Name | Lines | Late lines | Late rate |
| --- | ---: | ---: | ---: |
| Perfect Fitness Perfect Rip Deck | 23,478 | 13,473 | 57.39% |
| Nike Men's CJ Elite 2 TD Football Cleat | 21,263 | 12,121 | 57.01% |
| Nike Men's Dri-FIT Victory Golf Polo | 20,116 | 11,476 | 57.05% |
| O'Brien Men's Neoprene Life Vest | 18,470 | 10,565 | 57.20% |
| Field & Stream Sportsman 16 Gun Fire Safe | 16,595 | 9,516 | 57.34% |
| Pelican Sunstream 100 Kayak | 14,840 | 8,492 | 57.22% |
| Diamondback Women's Serene Classic Comfort Bike | 13,157 | 7,487 | 56.91% |
| Nike Men's Free 5.0+ Running Shoe | 11,646 | 6,629 | 56.92% |
| Under Armour Girls' Toddler Spine Surge Running Shoe | 10,164 | 5,865 | 57.70% |
| Fighting video games | 804 | 455 | 56.59% |

Jack's grid (Mon 2026-11-23) matched the top rows and the tail exactly (118 rows;
last rows include SOLE E25 Elliptical 10 lines / 7 late / 70.00% and Bushnell Pro X7
Jolt Slope Rangefinder 8 lines / 6 late / 75.00%).

## By late rate (for contrast)

Highest rates overall sit on trivial bases: Bushnell rangefinder 75.00% on 8 lines,
SOLE E25 Elliptical 70.00% on 10 lines. Among products with at least 100 lines, the
rate leader is Team Golf St. Louis Cardinals Putter Grip at 66.33% (297 lines, 197 late).

## The headline

The catalog is nine flagship products and a long tail: the top nine products by volume
contribute 85,624 of the 98,977 late lines (86.5%), every one of them at a rate within
half a point of the company-wide 57.29%. After ninth place the volume falls off a cliff
(10,164 lines down to 804). No product is unusually late-prone at any meaningful scale;
the same company-wide promise problem, seen at product grain. Product names are stored
truncated in the source (e.g. "Diamondback Women's Serene Classic Comfort Bi"), which is
why his grid shows cut-off names; each name is one spelling per the Nov 20 checks.

## Grading traps to watch
- Expect 118 rows, one per product.
- A rate-sorted answer without a volume floor names products with 6-7 late lines as the
  "worst"; the count ranking is the primary answer to "most often."
