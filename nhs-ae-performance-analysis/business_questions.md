# NHS England A&E Performance Analysis (2024–2026)

## 1. Business problem

Emergency care providers need to manage patient demand, waiting times and emergency admissions while maintaining timely access to care. This project analyses differences in A&E performance across reporting providers and over time to identify periods and organisations that may require further operational investigation.

## 2. Project objective

Analyse two complete financial years of official NHS England monthly A&E activity data to assess changes in demand, four-hour performance, emergency admissions and prolonged waits following a decision to admit. Produce validated, reproducible analysis and an interactive dashboard to support evidence-based discussion of operational performance.

## 3. Scope and stakeholders

- Geography: England.
- Period: April 2024 to March 2026 (financial years 2024–25 and 2025–26; 24 months).
- Unit of analysis: reporting provider and month; department-type breakdowns where available.
- Audience: NHS operational managers, performance analysts and healthcare decision-makers.
- Sources: NHS England Monthly A&E Attendances and Emergency Admissions, provider-level data.
- Tools: Excel, Power Query, PostgreSQL, DBeaver, Power BI and GitHub. Python is a fallback only if required.

## 4. Business questions

| ID | Business question | Measures and analytical approach |
| --- | --- | --- |
| Q1 | How has A&E demand changed over the 24 months and between financial years? | Total attendances, average daily attendances, same-month year-on-year change and annual comparison. |
| Q2 | How has four-hour performance changed nationally and year-on-year? | Monthly and annual weighted performance, breach rates and percentage-point changes. |
| Q3 | Which providers have the highest and lowest four-hour performance? | Attendance-weighted provider rates, rankings and activity volumes, comparing like-for-like department types. |
| Q4 | Which providers improved or deteriorated most between financial years? | Year-on-year percentage-point change in annual four-hour performance for comparable providers, subject to adequate coverage and volume. |
| Q5 | How do the two winter periods compare in terms of demand, admissions and waiting times? | Compare December–February in 2024–25 and 2025–26 using daily attendance, admissions, weighted performance and long-wait measures. |
| Q6 | What is the association between A&E demand, admission rates and four-hour performance? | Provider-month scatter plots and descriptive correlations; compare Type 1 and all types where denominators align. |
| Q7 | Which providers report the greatest burden of prolonged waits following a decision to admit? | Counts and rates of waits over 12 hours after decision to admit, with matching admission denominators subject to source verification. |
| Q8 | How does Type 1 A&E performance differ from all-type performance? | Type-specific and all-type attendance and weighted four-hour rates; percentage-point differences and department-mix context. |


## 5. Official sources

- [NHS England: A&E Attendances and Emergency Admissions](https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/)
- [Financial year 2024–25](https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/ae-attendances-and-emergency-admissions-2024-25/)
- [Financial year 2025–26](https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/ae-attendances-and-emergency-admissions-2025-26/)
- [NHS England: data quality and reporting guidance](https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/data-quality/)
