
CREATE TABLE jobs (
    job_id BIGINT PRIMARY KEY,
    title TEXT,
    company TEXT,
    location TEXT,
    description TEXT,
    salary_min NUMERIC,
    salary_max NUMERIC,
    created_date TEXT,
    contract_type TEXT,
    category TEXT,
    job_url TEXT,
    salary_is_predicted INTEGER,
    search_term TEXT,
    standard_role TEXT,
    salary_midpoint NUMERIC,
    experience_level TEXT,
    work_mode TEXT
);

select * 
from jobs;


SELECT COUNT(*) AS total_jobs
FROM public.jobs;


SELECT column_name
FROM information_schema.columns
WHERE table_name = 'jobs';

