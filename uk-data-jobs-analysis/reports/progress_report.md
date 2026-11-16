# UK Data Jobs Market Analysis — Progress Report

**Last updated:** 16 November 2026  
**Project status:** Data collection, Python preparation, PostgreSQL analysis and two-page Power BI report completed.  
**Next:** Review the final project report, tidy the repository and prepare the GitHub portfolio entry.

## 1. Project aim

Explore a collected sample of UK data-related job advertisements to compare role availability, salaries, experience labels, locations and working arrangements.

**Business question:** Which types of data jobs appear in the sample, and what do their salary and experience characteristics suggest for someone exploring the UK data job market?

## 2. Workflow and tools

`Adzuna API → Python (requests, Pandas) → raw CSV → prepared CSV → PostgreSQL (DBeaver) → Power BI`

The current project uses **two Python scripts**:

- `src/01_collect_jobs.py` — collects Adzuna API pages and can resume an interrupted collection.
- `src/02_prepare_jobs.py` — removes duplicate job IDs, classifies titles, prepares salaries and experience/work-mode categories, then saves datasets.

Seven API search terms were used: `data analyst`, `data scientist`, `bi analyst`, `business intelligence analyst`, `reporting analyst`, `insights analyst`, and `mi analyst`.

## 3. Collection and preparation results

| Stage | Advertisements |
|---|---:|
| Raw API search results | 7,516 |
| Repeated job IDs removed | 887 |
| Unique job IDs | 6,629 |
| Target roles retained for analysis | 1,131 |
| Additional analyst titles set aside for review | 764 |
| Other titles outside the defined target scope | 4,734 |

The original collection is preserved as `data/raw/jobs_raw_20261111_195437.csv`. The two current outputs are `data/processed/jobs_prepared.csv` and `data/processed/jobs_review.csv`.

Among the raw records, **5,279 contract types were missing**. The project did not delete jobs simply because that information was absent.

### Target roles

| Role | Jobs |
|---|---:|
| Data Analyst | 480 |
| Data Scientist | 440 |
| Insights Analyst | 70 |
| Reporting Analyst | 59 |
| BI Analyst | 59 |
| MI Analyst | 23 |
| **Total** | **1,131** |

Role labels are based on simple job-title matching, not a manually verified occupational classification.

## 4. Salary preparation

- Created `salary_midpoint = (salary_min + salary_max) / 2` where both values were positive and the range was valid.
- Applied an **analysis-only** midpoint range of **£20,000–£200,000**, inclusive; values outside it became blank for comparisons.
- Retained the original salary endpoints and kept all target jobs.
- **1,097** target adverts have a usable midpoint; **34** do not.
- **682** target adverts have salaries marked as **predicted** by Adzuna.

A midpoint is a comparison measure, not necessarily a verified annual salary. Some advertisements may refer to contract, part-time or other pay arrangements.

## 5. Experience and work-mode preparation

### Experience levels (title-based)

| Level | Jobs |
|---|---:|
| Entry Level | 84 |
| General Level | 711 |
| Senior Level | 336 |

"General Level" means the title contains no recognised entry/senior indicator. It does not mean the job has no experience requirement.

### Work arrangements (description keywords)

| Category | Jobs |
|---|---:|
| Not Specified | 832 |
| Hybrid | 192 |
| Remote Mentioned | 86 |
| On-site Mentioned | 21 |

Descriptions supplied through the API can be shortened. Keyword mentions do not verify employer work policies, and "Not Specified" does not mean on-site.

The target dataset contains **280 distinct location labels**, including **159 adverts** whose location is only `UK`.

## 6. PostgreSQL and SQL analysis — completed

Created the `uk_data_jobs_analysis` PostgreSQL database and imported **1,131** prepared records into the `jobs` table using DBeaver. Completed eight SQL analyses:

1. Total target advertisements.
2. Advertisements by standard role.
3. Advertisements by experience level.
4. Median salary midpoint by role.
5. Entry-level advertisements by role and percentage.
6. Most common location labels.
7. Work-mode distribution.
8. Median salary midpoint by experience level.

### Median salary midpoint by role

| Role | Jobs with salary | Median |
|---|---:|---:|
| Data Scientist | 432 | £60,557 |
| Insights Analyst | 68 | £49,080 |
| Reporting Analyst | 59 | £48,588 |
| Data Analyst | 463 | £46,784 |
| BI Analyst | 57 | £46,404 |
| MI Analyst | 18 | £45,444 |

### Entry-level advertisements by role

| Role | Entry-level adverts | Share of role |
|---|---:|---:|
| Data Analyst | 52 | 10.8% |
| Data Scientist | 22 | 5.0% |
| BI Analyst | 4 | 6.8% |
| Insights Analyst | 3 | 4.3% |
| Reporting Analyst | 2 | 3.4% |
| MI Analyst | 1 | 4.3% |
| **Total** | **84** | **7.4% of all targets** |

### Median salary midpoint by experience

| Level | Jobs with salary | Median |
|---|---:|---:|
| Entry Level | 78 | £37,775 |
| General Level | 690 | £48,885 |
| Senior Level | 329 | £61,115 |

Location results included `London, UK` (385), `UK` (159) and `Manchester, Greater Manchester` (39). These are **original labels**, not standardised city totals; London-area labels such as Farringdon are counted separately.

## 7. Power BI report — completed

The final **two-page dashboard** was checked against the exported PDF `dashboar of uk job market-5.pdf` (16 November 2026).

**Page 1 — Market Overview:**
- KPI cards: **1,131** total jobs, **280** distinct location labels, **192** hybrid mentions, **84** entry-level jobs.
- Job counts by role, experience-level counts, work-mode distribution and top 15 location labels.
- Interactive slicers for role, experience level and work mode in Power BI.

**Page 2 — Salary & Career Insights:**
- Median salary cards: **£37.78K** entry, **£48.88K** general and **£61.11K** senior.
- Median salary by role, median salary by experience, entry-level opportunities by role.
- An Azure Maps view of job locations focused on the United Kingdom in the latest PDF export.

The dashboard uses **median**, not average, for salary comparisons. PDF export is static; interactive slicers operate in the Power BI report.

## 8. Main findings so far

- **Data Analyst (480)** and **Data Scientist (440)** are the two largest target categories in this sample.
- **Data Scientist** has the highest median filtered salary midpoint (**£60,557**).
- Only **84 adverts (7.4%)** are explicitly identified as entry-level by their titles; other vacancies may also accept beginners.
- The median salary midpoint rises from **£37,775** for entry-level titles to **£61,115** for senior-level titles.
- The single most common specific location label is **London, UK (385)**; **159** adverts have no more specific location than `UK`.
- **832 adverts (73.6%)** have no work-mode keyword identified in the available description.

## 9. Limitations and publication checks

- API search results are a **convenience sample**, not all UK vacancies; search terms can overrepresent particular job families.
- Role and experience labels come from title keywords, and work-mode labels come from partial descriptions.
- Salary values include Adzuna predictions, may not be standardised annual offers, and reflect a deliberately restricted midpoint range.
- The `location` field mixes cities, neighbourhoods and country-wide labels; map geocoding is approximate.
- The title-based review category contains **764** adverts that were **not** manually adjudicated; they were excluded from the principal analysis but saved for future review.
- Before putting files on GitHub, keep `.env`/API credentials private; check Adzuna's terms before publishing raw job descriptions or full source data.

## 10. Remaining project work

- [x] Collect and inspect API data.
- [x] Consolidate nine early Python scripts into two reusable scripts.
- [x] Deduplicate, classify and prepare the data.
- [x] Load PostgreSQL and complete eight SQL queries.
- [x] Create and visually review the two-page Power BI report and PDF export.
- [x] Update the progress report and draft the GitHub README.
- [ ] Review the separate **final project report** and make any personal wording adjustments.
- [ ] Organise final repository files, verify `.gitignore`, and publish to GitHub when ready.

**Evidence:** Python/SQL execution outputs provided during the project and the exported Power BI PDF dated 16 November 2026. This is a record of work completed, not an independently audited UK-wide market study.
