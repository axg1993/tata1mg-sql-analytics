# Pharmacy & Diagnostics Analytics with MySQL

**Tata 1mg–inspired case study | Arunaday Gupta**

A SQL portfolio project exploring a simulated online pharmacy and diagnostics business. The analysis translates eight operational and commercial questions into actionable metrics using MySQL 8.0 and MySQL Workbench.

> Educational simulation, January 2025–October 2026. Not affiliated with or endorsed by Tata 1mg; results do not represent the company's actual performance.

[SQL analysis](sql/analysis.sql) · [Results and insights](docs/results.md) · [Data model and methodology](docs/data-model.md)

## Executive snapshot

| October 2026 orders | Delivered orders | Delivered revenue | Delivered AOV |
|:---:|:---:|:---:|:---:|
| **1,800** | **1,658** | **₹18,97,452.05** | **₹1,144.42** |

| Express delivery | Seasonal demand | Affordability |
|:---:|:---:|:---:|
| **28.22%** late in Pune | **98.46%** North-region Fever & Cold YoY growth | **₹7,77,909.30** estimated generic substitution savings |

*Computed on the supplied simulated dataset via a local compatibility check; see the validation note below.*

## Business questions and SQL techniques

| # | Analysis | Business purpose | SQL skills |
|---|---|---|---|
| 01 | Monthly performance | Track orders, delivery, revenue and AOV | Conditional aggregation, date ranges, `AVG` |
| 02 | Geographic demand | Identify high-volume cities and order share | Multi-table joins, subquery, grouping |
| 03 | Express delivery SLA | Identify where deliveries exceed 60 whole minutes | CTE, `TIMESTAMPDIFF`, Boolean aggregation |
| 04 | Seasonal sales | Compare September–October sales year over year | CTE, conditional sums, growth rate |
| 05 | Diagnostics demand spikes | Detect increases in weekly Fever Panel bookings | `YEARWEEK`, `LAG`, partitioning |
| 06 | Inventory availability | Quantify stockouts by city and product | `COUNT(DISTINCT)`, `HAVING`, joins |
| 07 | Collection performance | Rank phlebotomists within cities, preserving ties | CTE, `DENSE_RANK`, partitions |
| 08 | Generic substitution | Estimate savings and switching rates by category | Two aliases of `products`, `LEFT JOIN`, `CASE` |

## Data model

The relational dataset has nine tables. The eight completed queries use eight; consultations are in the source database but outside the analysis scope.

```mermaid
erDiagram
    CITIES ||--o{ CUSTOMERS : contains
    CITIES ||--o{ PHLEBOTOMISTS : assigns
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : purchased
    PRODUCTS o|--o{ ORDER_ITEMS : original
    CUSTOMERS ||--o{ LAB_BOOKINGS : books
    LAB_TESTS ||--o{ LAB_BOOKINGS : identifies
    PHLEBOTOMISTS ||--o{ LAB_BOOKINGS : collects
    CUSTOMERS ||--o{ CONSULTATIONS : schedules
```

| Source coverage | Records |
|---|---:|
| Cities | 15 |
| Customers | 5,000 |
| Products | 116 |
| Orders | 29,998 |
| Order items | 64,736 |
| Lab tests | 20 |
| Phlebotomists | 63 |
| Lab bookings | 11,565 |
| Consultations | 6,000 |

## Selected findings & recommendations

- **Commercial demand:** Delhi, Bengaluru and Mumbai account for approximately **44.84%** of orders. Prioritize capacity planning in these high-volume markets.
- **Delivery:** Pune's 28.22% express breach rate is about 3.5 times Delhi's 8.13%. Investigate local routing, staffing and fulfillment delays before changing nationwide operations.
- **Seasonality:** North-region delivered Fever & Cold sales increased 98.46% year over year. Use this regional signal to plan inventory and diagnostic staffing.
- **Diagnostics:** Four city-week booking spikes met the threshold, moving from Delhi to Jaipur to Lucknow in the simulated data. These are demand signals, not evidence of disease incidence.
- **Stockouts:** Six city-product combinations met the five-order threshold in Delhi and Gurugram. Prioritize affected products for availability review.
- **Affordability:** Diabetes products generated the greatest estimated savings (₹2,75,291.91). Monitor generic substitution opportunities and savings without making clinical equivalence claims.

Detailed output tables and interpretation are in [results.md](docs/results.md).

## Reproduce the analysis

**Requirements:** MySQL 8.0+, MySQL Workbench (or the MySQL command-line client), and the original course-provided `tata1mg_db.sql`.

1. In MySQL Workbench, connect to a disposable local MySQL instance.
2. Open the original `tata1mg_db.sql` and execute it to create and populate the database. **Warning:** the source dump drops and recreates `tata1mg_db`; do not import it into an existing database you need to preserve.
3. Open [sql/analysis.sql](sql/analysis.sql). Execute the entire script, or individual numbered sections in order. Eight analytical result sets are returned.
4. Compare the output with [docs/results.md](docs/results.md). Monetary values are in INR, percentages are on a 0–100 scale.

CLI alternative (prompts for your local database password):

```bash
mysql -u YOUR_USERNAME -p < /path/to/tata1mg_db.sql
mysql -u YOUR_USERNAME -p < sql/analysis.sql
```

The source course dump and slide deck are intentionally not redistributed; obtain them from the original course/material provider. The repository contains the portfolio analysis and derived results, not customer-level records.

## Repository structure

```text
.
├── README.md
├── sql/
│   └── analysis.sql       # Eight numbered, documented MySQL queries
└── docs/
    ├── data-model.md       # Table grain, keys and metric definitions
    └── results.md          # Results, interpretation and validation notes
```

## Validation and attribution

The eight queries were developed in MySQL as part of the original exercise. The portfolio edition preserves the student's analytical approach and aligns definitions with the supplied brief, including delivered-only AOV, minimum booking/stockout thresholds, complete date ranges, stable grouping keys and consecutive-week comparisons. The portfolio results were recomputed from the provided simulation using a temporary SQLite compatibility check with custom MySQL date-function equivalents. All nine table counts and foreign keys were checked, and all eight analytical statements returned results. The final script is written for MySQL 8.0; a fresh MySQL-server execution was not performed in the packaging environment. Minor decimal rounding may differ.

**Project author:** Arunaday Gupta.

**Case-study source and simulated data:** Ayushi Jain / @analyticswithayushi, *Tata 1mg SQL Project* (supplied educational materials). Only completed questions 1–8 are included; the five uncompleted homework requests are outside the scope.
