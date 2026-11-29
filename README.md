![Retail analytics animated banner](assets/banner.svg)

# Retail Store Transactions | Data Analytics

![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white) ![SQLite](https://img.shields.io/badge/SQLite-003B57?logo=sqlite&logoColor=white) ![Power BI](https://img.shields.io/badge/Power_BI-F2C811?logo=powerbi&logoColor=black)

[Overview](#overview) · [Findings](#findings) · [Dashboard](#dashboard) · [Files](#files) · [Run locally](#run-locally) · [Interactive edition](README.html)

## Overview
An end-to-end retail analytics case study covering data validation, Excel summaries, Python EDA, SQL and Power BI reporting.

| Revenue | Transactions | Units | Average transaction | Stores | Locations |
|---:|---:|---:|---:|---:|---:|
| 2,207,643.55 | 2,000 | 11,057 | 1,103.82 | 10 | 4 |

Period: 2023-01-01 to 2025-06-30. Currency unspecified.

## Workflow
```mermaid
flowchart LR
 A[Raw Excel] --> B[Validate and transform] --> C[Excel / Python / SQL] --> D[Power BI] --> E[Business insights]
```

<details><summary>Data quality and schema</summary>

- 2,000 records, 17 cleaned columns; Month, Year and CalculatedTotal are derived.
- Missing cells: 0; duplicate rows: 0; duplicate IDs: 0.
- Price mismatches: 0.
- Fields: Date, Time, StoreID, Location, Product, Quantity, UnitPrice, PaymentType, TransactionID, Cashier, StoreManager, TimeOfDay, DayOfWeek, TotalPrice, Month, Year, CalculatedTotal.

</details>

## Findings
| Dimension | Revenue leader | Recorded revenue |
|---|---|---:|
| Product | Monitor | 347,995.64 |
| Location | Store C | 595,009.04 |
| PaymentType | Debit Card | 498,721.24 |
| TimeOfDay | Evening | 856,664.52 |
| DayOfWeek | Tuesday | 358,667.30 |

<details><summary>Product revenue breakdown</summary>

| Product | Revenue | Share |
|---|---:|---:|
| Monitor | 347,995.64 | 15.8% |
| Phone | 326,211.21 | 14.8% |
| Printer | 325,584.95 | 14.7% |
| Chair | 319,442.15 | 14.5% |
| Tablet | 309,867.79 | 14.0% |
| Desk | 293,278.60 | 13.3% |
| Laptop | 285,263.21 | 12.9% |

</details>

## Dashboard
![Original Power BI dashboard](Dashboard.png)

Original screenshot; PBIX is not included. The map lacks real geographic coordinates and some visual aggregations could be improved.

## Files
| Artifact | Link |
|---|---|
| Original dataset | [raw_transactions.xlsx](raw_transactions.xlsx) |
| Cleaned data | [cleaned_transactions.csv](cleaned_transactions.csv) |
| Excel analysis | [Excel_Analysis.xlsx](Excel_Analysis.xlsx) |
| Python EDA | [Python_EDA.ipynb](Python_EDA.ipynb) |
| SQL queries | [analysis.sql](analysis.sql) |
| SQLite database | [retail.sqlite](retail.sqlite) |
| Final report | [Final_Report.pdf](Final_Report.pdf) |
| Dashboard screenshot | [Dashboard.png](Dashboard.png) |

## Run locally
```bash
python -m pip install pandas matplotlib jupyter
jupyter notebook Python_EDA.ipynb
```
Run the SQL queries in a SQLite client against `retail.sqlite`.

```sql
SELECT Product, ROUND(SUM(TotalPrice), 2) AS revenue
FROM transactions GROUP BY Product ORDER BY revenue DESC;
```

Open `README.html` locally for the interactive edition. GitHub does not execute its JavaScript in the README preview.

## Recommendations
Review inventory allocation for high-revenue products, investigate store differences, and compare staffing needs against transaction counts by time of day. Validate interventions before rollout.

## Limitations
No confirmed currency, cost, customer ID, inventory or return fields. Revenue is not profit. 2025 is partial-year data. Rankings are descriptive, not causal. Verify permission to publish the dataset and staff identifiers before making the repository public.
