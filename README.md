# Retail Sales Profitability Analysis

## Business Question
Which products, regions, and discount levels make money, and which ones lose it?

## Tools Used
- Python (pandas, numpy, matplotlib, seaborn): cleaning and analysis
- SQL (SQLite): business queries on the `orders` table
- Excel: PivotTable cross-check
- Power BI: interactive dashboard

## Key Findings
- Highest-margin category: Technology with a margin of 17% (tied with Office Supplies at 17%, but Technology generates higher total profit at $145,454.95)
- Loss-making sub-categories: Tables, Bookcases, Supplies
- Discount threshold where margin turns negative: Above 20% (specifically the 21-40% discount band, where margin drops to -15.3%)
- Region with the lowest margin: Central (8%)

## Recommendations
- **Discounts:** Limit discounts to 20% or less, since margin turns negative above that level.
- **Loss-making sub-categories:** Review pricing or stop selling Tables and Bookcases, which lost a combined $21,196.04.
- **Lowest-margin region:** Investigate costs and pricing in Central, which has the lowest margin at 8%.
- **Customer segment and shipping:** Focus promotions on Home Office, the highest-margin group, and check whether Same Day shipping reduces profit.
-


## Data Quality
The cleaned dataset was checked before analysis. Results are saved in `reports/data_quality_log.csv` and `reports/deduplication_log.csv`.

| Check | Result |
|---|---|
| Total rows | 9,994 |
| Exact duplicate rows | 0 (removed in code) |
| Duplicate Order ID + Product ID pairs | 7 (kept as separate line items) |
| Missing values | 0 |
| Ship date before order date | 0 |
| Sales zero or negative | 0 |
| Discount outside 0 to 1 | 0 |

**Cleaning decisions:** Exact duplicate rows were removed with `drop_duplicates()`. Order ID + Product ID pairs were kept because their Quantity, Sales, or Profit values differ, confirming they are separate line items.

## Project Structure
- **data/raw/                 original dataset (unchanged)
- **data/processed/           cleaned dataset
- **notebooks/                analysis notebook
- **sql/                      SQLite database
- **excel/                    Excel workbook
- **powerbi/                  Power BI dashboard
- **reports/                  exported charts and summaries
