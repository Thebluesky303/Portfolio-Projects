# UK Data Jobs Market Analysis

**An end-to-end UK job-advertisement analysis using Adzuna API, Python, PostgreSQL and Power BI.**

This project explores a collected sample of UK data-related job advertisements to understand the mix of job roles, salary midpoints, entry-level opportunities, locations and mentions of hybrid/remote work.

## Project workflow

```text
Adzuna API
    ↓
01_collect_jobs.py → data/raw/*.csv
    ↓
02_prepare_jobs.py → data/processed/jobs_prepared.csv
    ↓
PostgreSQL + DBeaver → SQL market analysis
    ↓
Power BI → Market Overview + Salary & Career Insights
```

## Key results

| Metric | Result |
|---|---:|
| Raw API results | 7,516 |
| Unique job IDs after deduplication | 6,629 |
| Target adverts in the final analysis | 1,131 |
| Data Analyst adverts | 480 |
| Data Scientist adverts | 440 |
| Entry-level-labelled adverts | 84 (7.4%) |
| Available salary midpoints | 1,097 |
| Median Data Scientist salary midpoint | £60,557 |
| Median entry-level salary midpoint | £37,775 |

The numbers describe **this search-based dataset**, not the complete UK labour market. Experience categories come from job titles. Many salary values are estimates.

## Dashboard

The Power BI report has two pages:

- **Market Overview:** KPI cards, role counts, experience levels, work-mode mentions, location counts and filters.
- **Salary & Career Insights:** filtered median salaries, entry-level opportunities and a UK-focused location map.

The latest reviewed dashboard export is **`dashboar of uk job market-5.pdf`**. For GitHub, consider renaming it to `reports/uk_data_jobs_dashboard.pdf` and adding a link here after copying the file into the repository.

## Project files

```text
uk-data-jobs-analysis/
├── src/
│   ├── 01_collect_jobs.py
│   └── 02_prepare_jobs.py
├── data/
│   ├── raw/                # original API snapshot(s)
│   └── processed/
│       ├── jobs_prepared.csv
│       └── jobs_review.csv
├── sql/
│   ├── 01_create_jobs.sql
│   └── 02_market_analysis.sql
├── reports/
│   ├── progress_report.md
│   ├── final_project_report.md
│   └── uk_data_jobs_dashboard.pdf
├── .env                   # local only; do NOT commit
└── README.md
```

*The folder tree shows the intended final organisation. Copy or rename your local SQL and PDF files into these locations if they are not there yet.*

## Run the Python pipeline

Use Python 3 and install the dependencies:

```bash
pip install requests pandas python-dotenv
```

Create a local `.env` file in the project root:

```text
ADZUNA_APP_ID=your_app_id
ADZUNA_APP_KEY=your_app_key
```

To **prepare the existing raw CSV** without making an API request:

```bash
python src/02_prepare_jobs.py data/raw/jobs_raw_20261111_195437.csv
```

To collect a **new** API snapshot (only when needed):

```bash
python src/01_collect_jobs.py
```

The collection script starts new collection work unless a saved incomplete collection exists to resume. The preparation script reads a local raw CSV; it **does not call Adzuna**. It outputs `jobs_prepared.csv` and `jobs_review.csv`.

## PostgreSQL and SQL

The analysis uses one PostgreSQL database, **`uk_data_jobs_analysis`**, with a `jobs` table holding **1,131** target adverts. The data were imported from `jobs_prepared.csv` using DBeaver.

The SQL work covers eight questions: total jobs, jobs by role, jobs by experience, median salary by role, entry-level roles, location labels, work modes and median salary by experience.

PostgreSQL median example:

```sql
SELECT
    standard_role,
    ROUND(
        PERCENTILE_CONT(0.5) WITHIN GROUP
        (ORDER BY salary_midpoint)::numeric, 0
    ) AS median_salary
FROM jobs
GROUP BY standard_role
ORDER BY median_salary DESC;
```

## Methodology and limitations

- Jobs were retrieved using seven data-related search keywords, with overlapping results deduplicated by Adzuna job ID.
- Target roles were selected using keyword-based job-title rules; 764 additional analyst adverts were held separately for review.
- `salary_midpoint` was calculated for valid salary endpoints. Midpoints outside **£20,000–£200,000** were excluded from salary comparison but the jobs were retained.
- Salary data include **682 Adzuna-predicted values** in the target sample; they should not all be interpreted as verified annual employer offers.
- Work modes were inferred from shortened descriptions, and places were not fully standardised.
- The sample is **not** a representative count of all UK data-sector vacancies.

See [`reports/progress_report.md`](reports/progress_report.md) for the completed workflow and detailed counts, and `reports/final_project_report.md` for the narrative report.

## Security and responsible sharing

Never upload `.env`, API credentials, passwords, or connection strings containing secrets. Before publishing full raw job records or descriptions, review the data provider's redistribution terms. You may publish the code, SQL, aggregate findings and dashboard screenshots/PDF separately.

## Tools

Python, Pandas, Requests, PostgreSQL 17, DBeaver, Power BI.
