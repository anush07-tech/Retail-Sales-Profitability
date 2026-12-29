# Retail Sales Profitability Analysis

## Business Question

Which products, regions, and discount levels make money, and which ones lose it?

## Tools Used

- **Python** (pandas, NumPy, Matplotlib, Seaborn): cleaning and analysis
- **SQL** (SQLite): business queries on the `orders` table
- **Excel**: PivotTable cross-check
- **Power BI**: interactive dashboard (`powerbi/retail_dashboard.pbix`)

## Overview

The dataset is the Superstore sample: 9,994 order line items from 5,009 orders, 793 customers and 1,862 products, dated 2014 to 2017. Total sales are $2,297,200.86, total profit is $286,397.02, and the overall profit margin is 12.47%. The average discount is 15.62%.

## Key Findings

- **Most profitable category:** Technology, with $145,454.95 profit and a 17.40% margin. Office Supplies has a similar margin (17.04%) but lower profit.
- **Least profitable category:** Furniture, with a 2.49% margin. It earns $18,451.27 profit on $741,999.80 in sales.
- **Loss-making sub-categories:** Tables (-$17,725.48, margin -8.56%), Bookcases (-$3,472.56, margin -3.02%) and Supplies (-$1,189.10, margin -2.55%).
- **Discount threshold:** the margin turns negative above a 20% discount. Line items with 1–20% discounts earn an 11.91% margin. The 21–40% band has a margin of -15.30%, and the 41%+ band has a margin of -77.40%.
- **Lowest-margin region:** Central, at 7.92%. West is highest at 14.94%.
- **Highest-margin segment:** Home Office, at 14.03%. Consumer is lowest at 11.55%.
- **Shipping mode:** margins are similar across modes, from 12.08% (Standard Class) to 13.93% (First Class).
- **Yearly trend:** margin rose from 10.23% in 2014 to 13.43% in 2016, then eased to 12.74% in 2017.

## Recommendations

- **Discounts:** limit discounts to 20% or less. Above that level, most sales lose money.
- **Loss-making sub-categories:** review pricing on Tables, Bookcases and Supplies, which lost a combined $22,387.14. Tables and Bookcases alone lost $21,198.04. Consider stopping or repricing Tables first.
- **Furniture:** its 2.49% margin is far below the other categories. Look at the costs and pricing of Furniture sub-categories, especially Tables.
- **Central region:** investigate costs and pricing, since it has the lowest margin at 7.92%.
- **Customer segment:** Home Office has the highest margin, so it is a good target for promotions that don't rely on deep discounts.

## Data Quality

The raw file is `data/raw/Sample - Superstore.csv`. It is not UTF-8 encoded, so load it with `encoding="latin-1"`.

| Check | Result |
|---|---|
| Total rows | 9,994 |
| Missing values | 0 |
| Exact duplicate rows | 0 |
| Order ID + Product ID pairs repeated | 8 (16 rows) |
| Ship date before order date | 0 |
| Sales zero or negative | 0 |
| Discount outside 0 to 1 | 0 |

**Duplicate handling:** exact duplicates are removed with `drop_duplicates()`. None were found, so no rows were removed. The 8 repeated Order ID + Product ID pairs are kept:

- Seven pairs differ in Quantity, Sales or Profit, so they are separate line items.
- One pair (US-2014-150119, FUR-CH-10002965, rows 3406 and 3407) is identical in every field except Row ID. It is probably a double entry. It is kept in this analysis and should be reviewed. If it is removed, total sales fall by $281.37 and total profit rises by $12.06.

The results are saved in `reports/data_quality_log.csv` and `reports/deduplication_log.csv`.

## Discount Bands

Discount bands are measured in **line items**, not orders. One order can contain items with different discounts, so it can appear in more than one band. Do not add the band counts together to get an order total.

| Discount band | Line items | Sales | Profit | Margin |
|---|---|---|---|---|
| No discount | 4,798 | $1,087,908.47 | $320,987.60 | 29.51% |
| 1–20% | 3,803 | $846,522.24 | $100,785.47 | 11.91% |
| 21–40% | 460 | $234,137.90 | -$35,817.47 | -15.30% |
| 41%+ | 933 | $128,632.25 | -$99,558.59 | -77.40% |

## Project Structure

- **data/raw/**: original dataset (unchanged)
- **data/processed/**: cleaned and deduplicated datasets
- **notebooks/**: `data_exploration.ipynb`, the full analysis
- **sql/**: `retail.db` (SQLite database) and two query files, `analysis_queries.sql` (sub-category ranking) and `running_total.sql` (yearly profit with running total)
- **excel/**: `superstore_analysis.xlsx`, PivotTable cross-check
- **powerbi/**: `retail_dashboard.pbix`, interactive dashboard
- **reports/**: charts and summary tables

## Installation

Requires Python 3.9 or later.

````bash
pip install -r requirements.txt
