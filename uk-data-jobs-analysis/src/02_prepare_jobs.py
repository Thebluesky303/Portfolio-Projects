"""Inspect and prepare a raw Adzuna CSV for SQL and Power BI."""

import re
import sys
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
RAW_DIR = ROOT / "data" / "raw"
OUTPUT_DIR = ROOT / "data" / "processed"
TARGET_ROLES = [
    "Data Analyst", "Data Scientist", "BI Analyst",
    "Reporting Analyst", "Insights Analyst", "MI Analyst",
]


def classify_role(title):
    title = str(title).lower()
    if "data analyst" in title:
        return "Data Analyst"
    if "data scientist" in title:
        return "Data Scientist"
    if any(name in title for name in (
        "business intelligence analyst", "bi analyst", "bi support analyst"
    )):
        return "BI Analyst"
    if "reporting analyst" in title:
        return "Reporting Analyst"
    if ("insight analyst" in title or "insights analyst" in title
            or ("business insights" in title and "analyst" in title)):
        return "Insights Analyst"
    if "mi analyst" in title:
        return "MI Analyst"
    if "data analytics" in title and "analyst" in title:
        return "Data Analyst"
    if "analyst" in title:
        return "Review Analyst"
    return "Other"


def classify_experience(title):
    title = str(title).lower()
    if re.search(r"\b(senior|sr|lead|principal|head|director|manager)\b", title):
        return "Senior Level"
    if re.search(r"\b(junior|graduate|trainee|intern|internship|placement|apprentice)\b", title):
        return "Entry Level"
    return "General Level"


def classify_work_mode(description):
    text = str(description).lower()
    if "hybrid" in text:
        return "Hybrid"
    if "remote" in text or "work from home" in text:
        return "Remote Mentioned"
    if "on-site" in text or "onsite" in text:
        return "On-site Mentioned"
    return "Not Specified"


def main():
    # Optional filename: python src/02_prepare_jobs.py data/raw/jobs_raw_....csv
    if len(sys.argv) > 1:
        raw_file = Path(sys.argv[1])
        if not raw_file.is_absolute():
            raw_file = ROOT / raw_file
    else:
        files = list(RAW_DIR.glob("jobs_raw_*.csv"))
        if not files:
            raise FileNotFoundError("No jobs_raw_*.csv found in data/raw")
        raw_file = max(files, key=lambda file: file.stat().st_mtime)

    df = pd.read_csv(raw_file, dtype={"job_id": "string"})
    print("Raw CSV:", raw_file.name)
    print("Raw records:", len(df))
    print("Missing values (raw):\n", df.isna().sum().to_string())

    # One row per Adzuna job ID
    df = df.drop_duplicates(subset="job_id", keep="first").copy()
    print("Unique job IDs:", len(df))

    # Role classification; keep the uncertain records for future review
    df["standard_role"] = df["title"].apply(classify_role)
    print("\nRoles:\n", df["standard_role"].value_counts().to_string())
    review = df[df["standard_role"] == "Review Analyst"].copy()
    target = df[df["standard_role"].isin(TARGET_ROLES)].copy()
    print("\nTop review titles:\n", review["title"].value_counts().head(10).to_string())

    # Salary midpoint: keep only £20,000 to £200,000 (inclusive)
    target["salary_min"] = pd.to_numeric(target["salary_min"], errors="coerce")
    target["salary_max"] = pd.to_numeric(target["salary_max"], errors="coerce")
    valid_salary = (
        (target["salary_min"] > 0)
        & (target["salary_max"] > 0)
        & (target["salary_min"] <= target["salary_max"])
    )
    midpoint = (target["salary_min"] + target["salary_max"]) / 2
    target["salary_midpoint"] = midpoint.where(
        valid_salary & midpoint.between(20000, 200000)
    )

    # Title- and description-based categories
    target["experience_level"] = target["title"].apply(classify_experience)
    target["work_mode"] = target["description"].apply(classify_work_mode)

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    target.to_csv(OUTPUT_DIR / "jobs_prepared.csv", index=False)
    review.to_csv(OUTPUT_DIR / "jobs_review.csv", index=False)

    print("\nTarget jobs:", len(target))
    print("Review jobs:", len(review))
    print("Available salary midpoints:", target["salary_midpoint"].notna().sum())
    print("Unavailable salary midpoints:", target["salary_midpoint"].isna().sum())
    print("Predicted salaries:", (pd.to_numeric(
        target["salary_is_predicted"], errors="coerce") == 1).sum())
    print("\nExperience:\n", target["experience_level"].value_counts().to_string())
    print("\nWork mode:\n", target["work_mode"].value_counts().to_string())
    print("\nUnique locations:", target["location"].nunique())
    print("\nSaved: data/processed/jobs_prepared.csv")
    print("Saved: data/processed/jobs_review.csv")


if __name__ == "__main__":
    main()
