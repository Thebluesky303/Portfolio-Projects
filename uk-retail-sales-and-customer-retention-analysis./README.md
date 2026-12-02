# UK Retail Sales & Customer Retention Analysis

## Project Overview

An end-to-end data analytics project exploring historical transactions from a UK-based online retailer between 1 December 2009 and 9 December 2011.

The project uses Python for data preparation, PostgreSQL and SQL for business analysis, and Power BI with DAX to visualise sales performance, customer behaviour, product demand and cancellations.

## Business Questions

1. How does sales performance change over time?
2. Which products contribute the most to sales?
3. Which countries generate the most sales?
4. What proportion of identifiable customers make more than one purchase?
5. How does customer retention change after the first observed purchase?
6. Which customer groups, based on RFM scores, contribute the most revenue?
7. How do cancellations affect sales revenue?

## Tools and Technologies

- **Python (Pandas, Jupyter Notebook):** Data exploration, cleaning and preparation.
- **PostgreSQL and DBeaver:** Data storage, validation and SQL analysis.
- **SQL:** Aggregations, CTEs, window functions, cohort analysis and RFM scoring.
- **Power BI Service and DAX:** Calculated measures, customer analysis and interactive visualisation.

## Dataset

Source: [UCI Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

The original Excel workbook contains 1,067,371 transaction lines across two worksheets. After removing 22,523 verified overlapping records, the prepared dataset contains **1,044,848 rows and 12 columns**.

| Transaction type | Rows |
| --- | ---: |
| Sale | 1,019,654 |
| Cancellation | 19,164 |
| Other/Adjustment | 6,030 |
| **Total** | **1,044,848** |

## Project Workflow

1. **Data preparation:** Inspected and merged the worksheets, investigated missing values and duplicate-looking records, classified transactions and added Revenue, Year and Month columns.
2. **Database and SQL analysis:** Imported the prepared CSV into PostgreSQL, validated the data and answered the seven business questions.
3. **Power BI reporting:** Imported the prepared CSV into Power BI Service, created DAX measures and calculated tables for cohort retention and RFM scores, and built a three-page interactive report.

## Key Results

| Metric | Result |
| --- | ---: |
| Gross sales | £20,533,741.90 |
| Net sales after classified cancellations | £19,068,064.67 |
| Average order value | £512.36 |
| Identifiable customers | 5,878 |
| Repeat customers | 4,255 |
| One-time customers | 1,623 |
| Repeat purchase rate | 72.39% |
| UK share of gross sales | 85.06% |
| Cancellation value | £1,465,677.23 |
| Cancellation value as a share of gross sales | 7.14% |

### Key Findings

- November was the highest-revenue month in both 2010 and 2011, reaching approximately £1.51 million in November 2011.
- The UK generated 85.06% of gross sales, while all other country labels accounted for 14.94%.
- The Regency Cakestand 3 Tier was the highest-revenue identifiable product in the SQL ranking.
- Of 5,878 identifiable customers, 4,255 placed more than one order during the observation period.
- The 487 customers with an RFM score of 555 contributed 47.64% of gross sales from identifiable customers.
- Classified cancellations totalled approximately £1.47 million. The recorded gross sales of Paper Craft, Little Birdie were fully offset by classified cancellations in the SQL analysis.

## Power BI Dashboard

### 1. Sales Performance

Gross and net sales, order counts, average order value, monthly trends, country rankings and UK versus international sales.

![Sales Performance](power%20bi/Screenshot%202026-12-02%20at%2021.59.14.png)

### 2. Customer Behaviour & Retention

Customer KPIs, monthly cohort retention, revenue by RFM score and the highest-spending customers.

![Customer Behaviour and Retention](power%20bi/Screenshot%202026-12-02%20at%2021.59.40.png)

### 3. Product Performance & Cancellations

Product rankings by gross revenue and units sold, cancellation KPIs and products ranked by cancellation value.

![Product Performance and Cancellations](power%20bi/Screenshot%202026-12-02%20at%2022.00.00.png)

[View the full Power BI report (PDF)](power%20bi/rettail%20portfolio%20dashboard.pdf)

## Business Recommendations

- Plan inventory and staffing around the observed autumn sales peaks.
- Test follow-up offers for one-time customers and measure subsequent purchases.
- Prioritise relationships with high-value customers using RFM scores.
- Investigate high-value cancellations and monitor gross and net sales together.
- Evaluate international opportunities using additional evidence on delivery costs, margins and demand.

## Repository Structure

```text
uk-retail-sales-and-customer-retention-analysis/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
│   └── 01_data_exploration.ipynb
├── src/
│   ├── 01_create_table.sql
│   ├── 02_data_validation.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_customer_analysis.sql
│   └── 05_cancellation_analysis.sql
├── power bi/
│   ├── rettail portfolio dashboard.pdf
│   └── Dashboard screenshots (.png)
├── report/
│   ├── 01_business_questions.md
│   └── 02_progress_report.md
└── README.md
```

The local project also contains a PBIX file. The raw and generated datasets can be kept locally and regenerated using the notebook rather than committed to GitHub.

## Reproducing the Analysis

1. Download the Online Retail II workbook from UCI and place it in `data/raw/online_retail_II.xlsx`.
2. Install the required Python libraries (`pandas`, `openpyxl`, `jupyter`) and run [the data exploration notebook](notebooks/01_data_exploration.ipynb) from the `notebooks/` directory. Create `data/processed/` if needed.
3. Create the `uk_retail_analytics` PostgreSQL database, connect to it, and create the transaction table using [01_create_table.sql](src/01_create_table.sql).
4. Import `data/processed/online_retail_cleaned.csv` with DBeaver, mapping the CSV headers to the existing SQL columns. Convert whole-number customer IDs to integers if needed and import empty IDs as NULL.
5. Run [the validation script](src/02_data_validation.sql) followed by the [sales](src/03_sales_analysis.sql), [customer](src/04_customer_analysis.sql) and [cancellation](src/05_cancellation_analysis.sql) analysis scripts.
6. Use the cleaned CSV in Power BI Service to recreate the report.

## Limitations

- This is historical data from one retailer, not a representation of today's UK retail market.
- December 2011 is incomplete and is excluded from monthly cohort retention analysis.
- Customer analysis excludes missing Customer IDs. Cohorts reflect first observed purchases, not confirmed customer acquisition dates.
- Within-sheet identical-looking transaction lines were retained because their validity could not be established.
- Net sales deduct classified cancellations only, not other adjustments; cancellation value is not an order cancellation rate. Costs and profits cannot be calculated.
- RFM uses gross spending and relative scores rather than company-defined marketing segments.
- Headline SQL and Power BI results agree at displayed precision, but product-level figures are not fully reconciled. Product exclusion lists differ between the saved SQL queries, and Power BI product grouping may differ from SQL.
