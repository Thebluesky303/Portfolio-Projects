# UK Retail Analytics — Progress Report

## Completed: Data Preparation

- Defined seven business questions and explored both Excel worksheets (1,067,371 rows).
- Removed 22,523 verified overlapping records, leaving 1,044,848 transaction lines.
- Checked missing values, repeated lines, negative quantities and prices. Retained unknown customer IDs and unverified duplicate-looking lines.
- Classified transactions as Sale, Cancellation or Other/Adjustment.
- Added Revenue, Year and Month and saved `online_retail_cleaned.csv`.

## Completed: SQL Analysis

- Imported and validated the prepared dataset in PostgreSQL using DBeaver.
- Analysed monthly sales, products, countries, repeat purchases, cohort retention, RFM scores and cancellations.
- Calculated customer value by RFM score without assigning company-specific segments.

## Completed: Power BI Report

- Imported the cleaned CSV into Power BI Service and created DAX measures and calculated tables.
- Built three pages: Sales Performance, Customer Behaviour & Retention, and Product Performance & Cancellations.
- Compared headline KPIs and selected customer results with SQL and exported the report as PDF and PBIX.
- Prepared the final report and GitHub README.

## Before Publication

- Align product exclusions across SQL and the three Power BI charts; investigate remaining product-level differences.
- Review the PBIX for public sharing, format currency consistently and note the partial final month.
- Add the existing notebook and SQL scripts to GitHub alongside the documentation and dashboard previews.
