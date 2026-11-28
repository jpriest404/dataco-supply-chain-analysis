# Project 3 — Q4 answer key (independent check, for grading his SQL)

**Question (approved 2026-11-18, Category_Name + days):** Which product categories drive the late deliveries?

**How these numbers were produced:** independent Python check of `dataco_supply_chain_raw.csv`
on 2026-11-23, excluding the 7,754 `Shipping canceled` rows, at line grain. Controls tie out:
50 categories, 172,765 lines, 98,977 late. The question has two halves: highest late RATE,
and most late LINES (the "drive" half). A rate-only answer is half the answer.

## Half 1: late rate by category (top and bottom)

| Category_Name | Lines | Late lines | Late rate |
| --- | ---: | ---: | ---: |
| Golf Bags & Carts | 61 | 42 | **68.85%** |
| Lacrosse | 329 | 206 | 62.61% |
| Pet Supplies | 472 | 290 | 61.44% |
| Cameras | 562 | 344 | 61.21% |
| Accessories | 1,697 | 1,014 | 59.75% |
| Music | 417 | 248 | 59.47% |
| Fitness Accessories | 296 | 176 | 59.46% |
| Boxing & MMA | 402 | 238 | 59.20% |
| Crafts | 458 | 271 | 59.17% |
| As Seen on  TV! | 66 | 39 | 59.09% |
| Sporting Goods | 336 | 198 | 58.93% |
| Strength Training | 109 | 64 | 58.72% |
| Books | 391 | 229 | 58.57% |
| ... | | | |
| Golf Apparel | 429 | 229 | 53.38% |
| Computers | 425 | 224 | 52.71% |
| Men's Golf Clubs | 274 | 135 | **49.27%** |

Jack's grid (Mon 2026-11-23) matched all 13 visible rows of this ranking exactly, in order.

## Half 2: late lines by volume (the drivers)

| Category_Name | Lines | Late lines | Late rate | Share of all late lines |
| --- | ---: | ---: | ---: | ---: |
| Cleats | 23,514 | 13,496 | 57.40% | 13.64% |
| Men's Footwear | 21,263 | 12,121 | 57.01% | 12.25% |
| Women's Apparel | 20,116 | 11,476 | 57.05% | 11.59% |
| Indoor/Outdoor Games | 18,470 | 10,565 | 57.20% | 10.67% |
| Fishing | 16,595 | 9,516 | 57.34% | 9.61% |
| Water Sports | 14,880 | 8,517 | 57.24% | 8.61% |
| Camping & Hiking | 13,157 | 7,487 | 56.91% | 7.56% |
| Cardio Equipment | 11,948 | 6,805 | 56.96% | 6.88% |

## The headline

The rate leaders are statistical noise on tiny bases: Golf Bags & Carts tops the rate table
at 68.85% on 61 lines (42 late lines in three years). The categories that actually drive the
company's 98,977 late lines are the big sellers, all running at ordinary rates within a point
of the company-wide 57.29%: Cleats, Men's Footwear, Women's Apparel, Indoor/Outdoor Games,
and Fishing together contribute about 58% of all late lines. Same signature as Q2 and Q3:
no category is broken; the promise problem is spread across the whole catalog, and it shows
up in volume wherever the sales volume is.

## Grading traps to watch
- Expect 50 rows, one per category. Padded labels stay as they are ('Cameras ', 'Books ',
  'As Seen on  TV!'); each category is one spelling per the Nov 20 DATALENGTH check.
- Denominator: each category's own lines for the rate; share of all late uses 98,977.
- A rate-only answer misses the "drive" half of the question; look for the volume columns.
