# Procurement Spend Analysis (Excel and basic SQL)

> **Sample data:** all suppliers and orders are made up. **AI assistance:** this project was built with AI help.

![Summary](dashboard.png)

## Problem
A company wants to know where its money goes, how much is bought without a contract, and which suppliers deliver late.

## Method
- 200 sample orders, 10 fictional suppliers, 5 categories, December 2025 to November 2026.
- **Excel:** `SUMIFS`, `COUNTIFS`, `IF`, `INDEX`/`MATCH`, conditional formatting and charts.
- **SQL (SQLite):** 5 beginner queries in `queries.sql`, checked against the Excel results.

## Results
| Measure | Result |
|---|---|
| Total spend | €754,620 |
| Largest category | Raw materials, €379,100 (50%) |
| Largest supplier | Steelfield Co, 32% of spend |
| Spend without a contract | €146,220 (19.4%) |
| Late orders | 35 of 200 (on-time rate 82.5%) |
| Lowest on-time supplier | Polymer Oak, 64% |

## Recommendations
1. Start contracts with Polymer Oak: it has the most spend without one (€47,920), 89% of the uncontracted raw materials spend.
2. Review late deliveries with the three suppliers below 80% on time: Polymer Oak (64%), Harbor Haul (65%) and Swiftlane Freight (67%).
3. Reduce dependence on Steelfield Co: find a second raw materials supplier, or first improve Polymer Oak.

## Limitations
- The data is made up, so the results show the method, not a real business.
- Spend alone does not show quality, price differences or risk.
- A late order counts the same whether it is 1 day or 9 days late.

## Files
| File | Content |
|---|---|
| `Procurement Spend Analysis.xlsx` | Data, Spend, Contracts, Delivery, Summary |
| `orders.csv` | The same orders, for SQL |
| `queries.sql` | 5 queries |

## Run the SQL
1. In DB Browser for SQLite, create a new database.
2. Choose **File > Import > Table from CSV file**, pick `orders.csv`, tick **Column names in first line** and name the table `orders`.
3. Open **Execute SQL**, paste one query and run it.
