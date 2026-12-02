# UK Retail Sales & Customer Retention Analysis — Final Report

**Period:** 1 December 2009 – 9 December 2011  
**Tools:** Python, Pandas, PostgreSQL, DBeaver, Power BI Service and DAX

## 1. Executive summary

The retailer recorded £20.53 million in gross sales and £19.07 million after classified cancellations. Sales peaked in November in both 2010 and 2011, and the UK contributed 85.06% of gross sales. Among identifiable customers, 72.39% purchased more than once. A relatively small group of high-scoring RFM customers contributed nearly half of identifiable customer revenue. These findings suggest priorities for seasonal stock planning, customer retention and investigation of high-value cancellations.

## 2. Data and methodology

The [UCI Online Retail II dataset](https://archive.ics.uci.edu/dataset/502/online+retail+ii) contains historical transactions from a UK-based online retailer. The two worksheets contained 1,067,371 transaction lines. Removing 22,523 verified cross-sheet overlaps produced 1,044,848 rows, with 12 columns after preparation.

| Transaction type | Records |
|---|---:|
| Sale | 1,019,654 |
| Cancellation | 19,164 |
| Other/Adjustment | 6,030 |
| Total | 1,044,848 |

The analysis uses distinct sale invoices for order counts, positive classified sales for gross revenue, and known customer IDs for customer metrics. The cleaned CSV was imported into PostgreSQL for analysis and into Power BI Service for visualisation. Cohort and RFM calculations were recreated in DAX and compared with selected SQL results.

## 3. Key performance indicators

| KPI | Result |
|---|---:|
| Gross sales | £20,533,741.90 |
| Classified cancellation value | £1,465,677.23 |
| Net sales after classified cancellations | £19,068,064.67 |
| Average order value | £512.36 |
| Identifiable purchasing customers | 5,878 |
| Repeat customers | 4,255 |
| One-time customers | 1,623 |
| Repeat purchase rate | 72.39% |
| Cancellation value / gross sales | 7.14% |

Net sales is an analytical measure (gross sales less classified cancellations), not profit or audited accounting revenue. Other adjustments are excluded. The dashboard displays approximately 40,000 orders; the submitted monthly SQL order counts sum to 40,077 (not independently verified as a full-period distinct count).

## 4. Business findings and recommendations

### Q1. Sales performance

November was the strongest sales month in both 2010 and 2011, with gross revenue of £1.47 million and £1.51 million respectively. February 2011 recorded the lowest complete-month sales (£523,631.89).

**Recommendation:** Plan inventory and operational capacity ahead of the September–November peak. Compare equivalent full months when monitoring growth.

### Q2. Product performance

Regency Cakestand 3 Tier (`22423`) generated £331,084.27 in gross sales in the SQL ranking of identifiable products. World War 2 Gliders (`84077`) led the quantity ranking with 106,379 units sold. Gross sales and quantity rankings therefore highlight different aspects of product performance.

**Recommendation:** Use both revenue and volume when planning stock; also consider cancellations before prioritising products. Standardise stock-code grouping and exclusion rules before relying on exact product comparisons.

### Q3. Geographical performance

The UK contributed £17.47 million (85.06%) of gross sales, compared with £3.07 million (14.94%) from all other country labels. Ireland (EIRE), the Netherlands, Germany and France were the leading non-UK markets by gross revenue.

**Recommendation:** Maintain the core UK market and assess the commercial feasibility of growth in established overseas markets using additional cost and delivery data.

### Q4. Repeat purchasing

Of 5,878 identifiable purchasing customers, 4,255 made more than one observed order (72.39%) and 1,623 made only one.

**Recommendation:** Test follow-up offers or reminders for first-time purchasers, then measure incremental repeat purchasing rather than assuming all one-time customers have churned.

### Q5. Customer retention

For the December 2009 cohort of 955 customers, 35.29% purchased in the following month, 33.40% in month two and 42.51% in month three. Retention is measured against the original cohort, so customers can return after missing a month.

**Recommendation:** Use the cohort matrix to identify appropriate re-engagement periods and compare customers at equivalent months since first observed purchase. December 2011 is excluded from the matrix because it is incomplete.

### Q6. Customer value (RFM)

Recency, frequency and monetary spending were scored separately from 1 to 5 using cumulative rankings, with tied values sharing a score. The `555` group contained 487 customers (8.29% of identifiable customers) and generated £8,304,876.66, or 47.64% of identifiable customer gross sales. Company-specific marketing segments were deliberately not imposed.

**Recommendation:** Prioritise investigation of high-value customer relationships and let the retailer define marketing segments using its own strategy, margins and customer information.

### Q7. Cancellations and returns

The dataset contained 19,164 classified cancellation lines across 8,291 distinct cancellation invoices, with 478,964 absolute quantity units and £1.47 million in cancellation value (7.14% of gross sales).

Product `23843` (Paper Craft, Little Birdie) recorded £168,469.60 in both gross sales and cancellation value in the submitted SQL results, leaving zero sales after those cancellations. Product `23166` (Medium Ceramic Top Storage Jar) recorded £77,479.64 in cancellation value.

**Recommendation:** Investigate the high-value reversals using order, fulfilment and return-reason records. Monitor cancellation value alongside gross sales. The data does not establish why these cancellations occurred.

## 5. Power BI report

The three-page report contains:

- **Sales Performance:** gross and net sales, orders, average order value, monthly trends, country rankings and UK vs international revenue, with Year and Country slicers.
- **Customer Behaviour & Retention:** customer counts, repeat purchase rate, monthly cohort heatmap, revenue by RFM score and top customers by spending.
- **Product Performance & Cancellations:** cancellation KPIs and product rankings by revenue, units and cancellation value.

[View the exported dashboard (PDF)](../powerbi/retail_dashboard.pdf).

## 6. Limitations and validation

- Historical data describes one retailer, not the current UK retail market. December 2011 ends on the ninth day.
- 235,287 transaction lines lack customer IDs. They remain in eligible sales totals but are excluded from customer metrics. First observed purchase does not establish actual acquisition; one-time purchasing does not prove churn.
- 11,812 duplicate-looking lines were retained because their validity could not be determined; their effect on results is not quantified.
- Positive sales and cancellation classification is rule-based. Cancellation quantities and values include financial or non-merchandise entries, and cancellation invoices are not matched to original orders. The 7.14% figure is a value ratio, not an order cancellation rate. No costs or return reasons are available.
- The dashboard headline metrics agree with the submitted SQL results at displayed precision. Selected cohort percentages and RFM outputs agree as well. Exact product-level reconciliation remains open: the saved PBIX uses different manual exclusion filters on each product chart, and some product totals differ from SQL (e.g. `85123A` displays £262k versus £258,065.91 in SQL). Case-insensitive stock-code grouping is one possible explanation, not a verified cause. Apply consistent exclusions and investigate grouping before publishing a fully reconciled version.
- Cohort and RFM calculated tables represent fixed historical periods, not recalculations for arbitrary report slicers. The PDF shows only the visible portion of scrollable visuals.
- The planned cancellation analysis by period was not included in the final dashboard; the analysis covers overall and product-level impacts.

## 7. Conclusion

The analysis highlights seasonal demand, dependence on the UK market, concentration of revenue among high-value customers and material cancellation-related reductions in sales. It provides a starting point for inventory planning, retention campaigns and targeted investigation of reversals. Recommendations should be tested against additional operational data before implementation.

## Evidence

Prepared notebook outputs, PostgreSQL query results recorded during the project, and the supplied Power BI PDF and PBIX report definitions. The live database and Power BI model were not independently rerun when preparing this report.
