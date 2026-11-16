"""Collect UK data job adverts from Adzuna. Resumes interrupted downloads."""

import csv
import json
import os
import time
from datetime import datetime
from pathlib import Path

import requests
from dotenv import load_dotenv

ROOT = Path(__file__).resolve().parent.parent
RAW_DIR = ROOT / "data" / "raw"
PROGRESS_FILE = RAW_DIR / "collection_progress.json"
PAGE_SIZE = 50
SEARCH_TERMS = [
    "data analyst",
    "data scientist",
    "bi analyst",
    "business intelligence analyst",
    "reporting analyst",
    "insights analyst",
    "mi analyst",
]
COLUMNS = [
    "job_id", "title", "company", "location", "description", "salary_min",
    "salary_max", "created_date", "contract_type", "category", "job_url",
    "salary_is_predicted", "search_term",
]

load_dotenv(ROOT / ".env")
APP_ID = os.getenv("ADZUNA_APP_ID")
APP_KEY = os.getenv("ADZUNA_APP_KEY")
if not APP_ID or not APP_KEY:
    raise ValueError("Add your Adzuna credentials to the project's .env file")


def fetch_page(term, page):
    """Retry temporary errors; never print the URL containing the API key."""
    url = f"https://api.adzuna.com/v1/api/jobs/gb/search/{page}"
    params = {
        "app_id": APP_ID,
        "app_key": APP_KEY,
        "what": term,
        "results_per_page": PAGE_SIZE,
    }

    for attempt in range(4):
        try:
            response = requests.get(url, params=params, timeout=30)
        except requests.RequestException:
            message = "Network problem"
        else:
            if response.status_code == 200:
                try:
                    return response.json()
                except ValueError:
                    raise RuntimeError("Adzuna returned invalid JSON") from None
            if response.status_code not in (429, 500, 502, 503, 504):
                raise RuntimeError(f"Adzuna returned HTTP {response.status_code}")
            message = f"Adzuna returned HTTP {response.status_code}"

        if attempt == 3:
            raise RuntimeError(f"{message}; collection paused")
        print(f"{message}. Retrying...")
        time.sleep(5 * (2 ** attempt))


def save_progress(csv_name, term_index, page):
    PROGRESS_FILE.write_text(
        json.dumps({"csv_name": csv_name, "term_index": term_index, "page": page}),
        encoding="utf-8",
    )


def main():
    RAW_DIR.mkdir(parents=True, exist_ok=True)

    if PROGRESS_FILE.exists():
        progress = json.loads(PROGRESS_FILE.read_text(encoding="utf-8"))
        csv_name = progress["csv_name"]
        term_index = progress["term_index"]
        start_page = progress["page"]
        if not (RAW_DIR / csv_name).exists():
            raise FileNotFoundError("Progress file exists, but its raw CSV is missing")
        print("Resuming previous collection")
    else:
        csv_name = f"jobs_raw_{datetime.now():%Y%m%d_%H%M%S_%f}.csv"
        term_index = 0
        start_page = 1
        save_progress(csv_name, term_index, start_page)
        print("Starting a new collection")

    csv_path = RAW_DIR / csv_name
    with csv_path.open("a", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=COLUMNS)
        if file.tell() == 0:
            writer.writeheader()

        for index in range(term_index, len(SEARCH_TERMS)):
            term = SEARCH_TERMS[index]
            page = start_page if index == term_index else 1
            print(f"\nSearching: {term}")

            while True:
                try:
                    data = fetch_page(term, page)
                except RuntimeError as error:
                    print(error)
                    print(f"Saved so far: {csv_path.relative_to(ROOT)}")
                    print("Run this same script again to resume.")
                    return

                jobs = data.get("results", [])
                if not isinstance(jobs, list):
                    print("Unexpected API response; collection paused")
                    return

                for job in jobs:
                    writer.writerow({
                        "job_id": job.get("id"),
                        "title": job.get("title"),
                        "company": (job.get("company") or {}).get("display_name"),
                        "location": (job.get("location") or {}).get("display_name"),
                        "description": job.get("description"),
                        "salary_min": job.get("salary_min"),
                        "salary_max": job.get("salary_max"),
                        "created_date": job.get("created"),
                        "contract_type": job.get("contract_type"),
                        "category": (job.get("category") or {}).get("label"),
                        "job_url": job.get("redirect_url"),
                        "salary_is_predicted": job.get("salary_is_predicted"),
                        "search_term": term,
                    })

                file.flush()
                print(f"Page {page}: {len(jobs)} records saved")

                total_available = data.get("count")
                finished = len(jobs) < PAGE_SIZE
                if isinstance(total_available, int):
                    finished = finished or page * PAGE_SIZE >= total_available

                if finished:
                    save_progress(csv_name, index + 1, 1)
                    break

                page += 1
                save_progress(csv_name, index, page)
                time.sleep(1)

    PROGRESS_FILE.unlink(missing_ok=True)
    print(f"\nCollection complete: {csv_path.relative_to(ROOT)}")
    print("Keep this raw CSV unchanged for data preparation.")


if __name__ == "__main__":
    main()
