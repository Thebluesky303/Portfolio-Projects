# UK Data Jobs Market Analysis
## Final Project Report

**Data source:** Adzuna UK Jobs API  
**Collection period:** November 2026  
**Tools:** Python, Pandas, PostgreSQL, DBeaver, Power BI  
**Analysis dataset:** 1,131 selected job advertisements  
**Report prepared:** 16 November 2026

---

## Executive summary

This project explored UK data-related job advertisements using the Adzuna API. The aim was to identify which job roles appeared most frequently in the collected data, compare salary midpoints, examine opportunities explicitly labelled as entry level, and describe common location and work-mode labels.

I collected **7,516** search results using seven data-related keywords. After removing **887** repeated job IDs, **6,629** unique records remained. A title-based classification selected **1,131** advertisements covering six target role categories. I prepared these records in Python, analysed them in PostgreSQL and presented the findings in a two-page Power BI report.

**Data Analyst** was the largest target category (**480 advertisements**), followed by **Data Scientist** (**440**). Data Scientist had the highest median filtered salary midpoint (**£60,557**), while only **84 advertisements (7.4%)** were explicitly identified as entry level by job-title keywords. A significant limitation is that salary values may be predicted or reflect different pay arrangements, and the API descriptions are sometimes shortened. Results should therefore be interpreted as findings from this **collected sample**, not as a complete measurement of the UK job market.

## 1. Introduction and business problem

People exploring careers in data analytics and data science often want to know which job roles appear in advertisements, what salaries are associated with those roles, and how many vacancies are explicitly labelled as junior or graduate opportunities. Job-search websites contain this information, but it is spread across many individual listings.

This project brings a sample of that information into one dataset and uses a straightforward analysis workflow to make comparisons easier. The focus is on **descriptive analysis** rather than forecasting, causal explanations or claims about every UK vacancy.

### Project objectives

1. Collect UK data-related job advertisements from an API and preserve the raw results.
2. Remove repeated job IDs and group relevant job titles into understandable role categories.
3. Prepare salary, experience, location and work-mode fields for analysis.
4. Use SQL to compare job counts and median salary midpoints.
5. Build a clear Power BI report with interactive filters and a UK location map.

## 2. Data source and collection

### 2.1 Source and search design

The data came from the **Adzuna UK Jobs API**. I used Python's `requests` library to retrieve paginated results and saved selected response fields as CSV records. The seven search terms were:

- `data analyst`
- `data scientist`
- `bi analyst`
- `business intelligence analyst`
- `reporting analyst`
- `insights analyst`
- `mi analyst`

The API responses included job IDs, titles, company and location labels, shortened descriptions, salary minimum and maximum values, posting dates, contract type, job URLs and a predicted-salary indicator.

A temporary HTTP 503 response interrupted the collection. A resume script allowed collection to continue from the remaining pages rather than discarding the downloaded records. For the final, simplified project, the collection logic was consolidated into `src/01_collect_jobs.py`.

### 2.2 Collection volume

| Search term | Raw records |
|---|---:|
| Data Scientist | 4,799 |
| Data Analyst | 1,701 |
| Reporting Analyst | 455 |
| Insights Analyst | 229 |
| BI Analyst | 193 |
| Business Intelligence Analyst | 97 |
| MI Analyst | 42 |
| **Total** | **7,516** |

These counts represent **search results**, not unique roles or distinct employers. One advertisement could be returned by more than one keyword.

## 3. Data preparation and classification

The preparation was completed with Pandas and later consolidated into `src/02_prepare_jobs.py`. The raw CSV was kept unchanged to preserve an original snapshot of the collection.

### 3.1 Deduplication and role selection

Duplicate records were identified using `job_id`. Keeping one record per ID reduced **7,516** raw results to **6,629** unique job IDs. Each unique record was then classified using words in its job title.

| Classification outcome | Records |
|---|---:|
| Target role categories | 1,131 |
| Other analyst titles for future review | 764 |
| Other roles outside the target definition | 4,734 |
| **Total unique jobs** | **6,629** |

The six target categories were Data Analyst, Data Scientist, BI Analyst, Reporting Analyst, Insights Analyst and MI Analyst. Titles not matching these patterns were **not automatically assumed to be irrelevant to the wider data profession**. The separate review CSV preserves other analyst titles for possible future refinement.

### 3.2 Missing values and salaries

In the raw data, **5,279** records had no contract-type value. Missing contract type alone was not a reason to remove a record.

For the target dataset, I calculated:

`salary_midpoint = (salary_min + salary_max) / 2`

A midpoint was retained only when both salary endpoints were positive, the minimum did not exceed the maximum, and the calculated midpoint was between **£20,000 and £200,000** inclusive. This was a practical comparison rule chosen for the project, **not a statement that pay outside those boundaries is invalid**. All job rows remained in the dataset, with an unavailable midpoint represented by a blank value.

- **1,097** target advertisements have an available salary midpoint.
- **34** have an unavailable midpoint after the project rules.
- **682** target advertisements have salaries marked by Adzuna as predicted.

The original salary endpoint fields were preserved.

### 3.3 Experience and work-mode categories

The experience classifier used job-title words such as `junior`, `graduate` and `trainee` for Entry Level, and `senior`, `lead` and `manager` for Senior Level. Remaining titles were labelled General Level, meaning the title provided **no clear classification signal**. It is not a verified assessment of the job's actual entry requirements.

The work-mode classifier searched available description text for `hybrid`, `remote`, `work from home`, `onsite` and similar phrases. Because API descriptions can be shortened, a missing match does not establish an on-site working arrangement.

## 4. Database and analytical methods

I imported the **1,131-record** prepared CSV into a PostgreSQL database named `uk_data_jobs_analysis`, using a single `jobs` table and the DBeaver graphical application. A single table was appropriate for the size and scope of this portfolio project.

Eight SQL queries investigated total job counts, counts by standard role, counts by experience level, median salary by role, entry-level jobs by role, top location labels, work-mode counts and median salary by experience.

For salary comparisons, I used the PostgreSQL `PERCENTILE_CONT(0.5)` median calculation and excluded blank `salary_midpoint` values. This avoids having a few high observations dominate the summary as much as they would affect a simple arithmetic average.

## 5. Results and findings

### 5.1 Advertisements by role

| Standard role | Jobs | Share of 1,131 targets |
|---|---:|---:|
| Data Analyst | 480 | 42.4% |
| Data Scientist | 440 | 38.9% |
| Insights Analyst | 70 | 6.2% |
| Reporting Analyst | 59 | 5.2% |
| BI Analyst | 59 | 5.2% |
| MI Analyst | 23 | 2.0% |

**Finding:** Data Analyst and Data Scientist together account for **920 of the 1,131** selected advertisements (about **81.3%**). This is influenced by the search keywords and should not be treated as the occupational balance across the entire UK market.

### 5.2 Median salary midpoint by role

| Role | Jobs with salary | Median midpoint |
|---|---:|---:|
| Data Scientist | 432 | £60,557 |
| Insights Analyst | 68 | £49,080 |
| Reporting Analyst | 59 | £48,588 |
| Data Analyst | 463 | £46,784 |
| BI Analyst | 57 | £46,404 |
| MI Analyst | 18 | £45,444 |

**Finding:** Data Scientist has the highest median salary midpoint in the selected data, **£13,773 above** Data Analyst. These are **filtered API salary midpoints**, not necessarily independently confirmed annual salaries or like-for-like compensation packages.

### 5.3 Experience-level distribution

| Title-based level | Jobs | Share |
|---|---:|---:|
| General Level | 711 | 62.9% |
| Senior Level | 336 | 29.7% |
| Entry Level | 84 | 7.4% |

**Finding:** Only **84** target advertisements explicitly contain recognised entry-level signals in their titles. This does **not** mean the remaining 1,047 require experience or that only 84 jobs are open to newcomers.

### 5.4 Entry-level opportunities by role

| Role | Entry-level adverts | Entry-level share within role |
|---|---:|---:|
| Data Analyst | 52 | 10.8% |
| Data Scientist | 22 | 5.0% |
| BI Analyst | 4 | 6.8% |
| Insights Analyst | 3 | 4.3% |
| Reporting Analyst | 2 | 3.4% |
| MI Analyst | 1 | 4.3% |

**Finding:** Data Analyst accounts for **52 of the 84** explicitly entry-level advertisements, or roughly **61.9%**. This suggests Data Analyst is the most visible entry-level-labelled target role **within this particular collection**.

### 5.5 Median salary midpoint by experience level

| Experience level | Jobs with salary | Median midpoint |
|---|---:|---:|
| Entry Level | 78 | £37,775 |
| General Level | 690 | £48,885 |
| Senior Level | 329 | £61,115 |

**Finding:** The senior-level median is **£23,340** higher than the entry-level median in this sample. This is a descriptive difference, not proof that changing an individual's title or seniority directly causes that pay change.

### 5.6 Locations

The prepared data contained **280 distinct location labels**. Common labels were:

| Original location label | Jobs |
|---|---:|
| London, UK | 385 |
| UK | 159 |
| Manchester, Greater Manchester | 39 |
| Farringdon, Central London | 24 |
| Bristol, South West England | 16 |

**Finding:** `London, UK` is the largest single specific label, but London's true total cannot be read directly from this row because neighbourhoods such as Farringdon and The City are reported separately. The `UK` category does not identify a particular city. Therefore, a simple label count is not a standardised regional employment measure.

### 5.7 Work arrangements

| Description-based category | Jobs | Share |
|---|---:|---:|
| Not Specified | 832 | 73.6% |
| Hybrid | 192 | 17.0% |
| Remote Mentioned | 86 | 7.6% |
| On-site Mentioned | 21 | 1.9% |

**Finding:** Nearly three-quarters of records had no recognised work-mode keyword in the available description. This limits the conclusions we can draw about remote or hybrid opportunities.

## 6. Power BI dashboard

The two-page Power BI report was developed from the prepared CSV and checked against the latest exported PDF on **16 November 2026**.

**Page 1 — Market Overview** presents total job advertisements, entry-level jobs, hybrid mentions and distinct location labels. Bar and column charts show job categories and experience distribution. A donut chart describes work-mode mentions, and a location chart shows commonly used location labels. Users can filter the interactive report by selected fields.

**Page 2 — Salary & Career Insights** shows median salary cards for Entry, General and Senior Level, a median salary comparison between roles, entry-level opportunity counts by role, a salary comparison by experience level and an Azure Maps location visual. In the latest PDF, the map is focused on the UK rather than the earlier overly wide Atlantic view.

The report is intended for exploration rather than predictive decision-making. The PDF is a static presentation of the visuals; the Power BI report contains the interactive experience.

## 7. Business interpretation

The findings provide a practical starting point for comparing job categories. A reader focusing on entry-level-labelled adverts can see that **Data Analyst** is the largest category in this collection, while a reader comparing salaries can see that **Data Scientist** has a higher sample median midpoint.

The results also highlight how incomplete job-advertisement information can shape conclusions. For example, location labels are not consistently granular, work-mode mentions are often absent and some salary values are predicted. A good interpretation therefore needs both the numerical results **and** clear statements about how they were produced.

For job seekers, this dashboard is most useful as a **descriptive reference** to guide further exploration of roles and advertisements. It should not be used alone to decide which positions are genuinely junior, which employers sponsor visas or what salary an individual will be offered.

## 8. Limitations

1. **Sampling bias:** Search-term results from one job board are not a complete or random sample of UK vacancies. Searches used different keywords and returned overlapping listings.
2. **Role-classification error:** Simple text matching can misclassify roles; the 764 analyst titles set aside for review were not individually verified.
3. **Salary comparability:** Predicted salaries, hourly or daily rates, freelance arrangements and annualised values may coexist. The £20,000–£200,000 midpoint filter is an analysis assumption.
4. **Experience uncertainty:** Title keywords indicate how a vacancy is labelled, not necessarily the employer's experience requirements.
5. **Description limits:** Shortened descriptions reduce the reliability of work-mode classification and prevent robust conclusions about required skills or sponsorship.
6. **Geographic ambiguity:** Locations combine cities, neighbourhoods and broad UK-wide labels; mapped points depend on geocoding interpretation.
7. **Time snapshot:** Advertisements were collected in November 2026. The results are not a historical trend or a forecast.

## 9. Possible improvements

If the project is extended, the most useful improvements would be a larger **time-series collection**, more careful manual review of ambiguous titles, a validated city/region field, more reliable pay-period labels, and additional data sources for cross-checking. Those would be new phases rather than requirements for the current portfolio project.

## 10. Conclusion

The project successfully demonstrated an end-to-end data analytics workflow: **API collection → Python cleaning and preparation → PostgreSQL/SQL analysis → Power BI visualisation**. From **7,516 raw API records**, I produced a consistent sample of **1,131 target job advertisements**, completed eight SQL analyses and built a two-page report showing role availability, filtered median salary midpoints, entry-level labels, work-mode mentions and locations.

The clearest sample findings were the concentration of Data Analyst and Data Scientist listings, the relatively small number explicitly labelled entry level, and the higher median salary midpoint among Data Scientist and senior-level advertisements. The results are useful when interpreted within the limitations of API search data and simple keyword classifications.

---

## Appendix — Reproducibility and evidence

**Core code:** `src/01_collect_jobs.py`, `src/02_prepare_jobs.py`  
**Data snapshot:** `data/raw/jobs_raw_20261111_195437.csv` (keep original)  
**Prepared dataset:** `data/processed/jobs_prepared.csv`  
**Review dataset:** `data/processed/jobs_review.csv`  
**SQL:** `sql/01_create_jobs.sql`, `sql/02_market_analysis.sql` (as organised in the local project)  
**Latest visual evidence:** `dashboar of uk job market-5.pdf` (two pages, 16 November 2026)  
**Project log:** `reports/progress_report.md`

**Data attribution:** Adzuna API; aggregate analysis performed using Python, PostgreSQL and Power BI. Numbers are sourced from the execution outputs and dashboard export supplied during project development; no independent market-wide benchmark is claimed.
