-- 1. Total number of jobs
SELECT COUNT(*) AS total_jobs
FROM jobs;


-- 2. Number of jobs by role
SELECT
    standard_role,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY standard_role
ORDER BY total_jobs DESC;


-- 3. Number of jobs by experience level
SELECT
    experience_level,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY experience_level
ORDER BY total_jobs DESC;


-- 4. Median salary by job role
SELECT
    standard_role,
    COUNT(*) AS total_jobs,
    COUNT(salary_midpoint) AS jobs_with_salary,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY salary_midpoint)::NUMERIC,
        0
    ) AS median_salary
FROM jobs
GROUP BY standard_role
ORDER BY median_salary DESC;



-- 5. Entry-level job opportunities by role
SELECT
    standard_role,
    COUNT(*) AS total_jobs,
    COUNT(*) FILTER (
        WHERE experience_level = 'Entry Level'
    ) AS entry_level_jobs,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE experience_level = 'Entry Level'
        ) / COUNT(*),
        1
    ) AS entry_level_percentage
FROM jobs
GROUP BY standard_role
ORDER BY entry_level_jobs DESC;


-- 6. Top 15 job locations
SELECT
    location,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY location
ORDER BY total_jobs DESC
LIMIT 15;



-- 7. Work arrangements
SELECT
    work_mode,
    COUNT(*) AS total_jobs,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM jobs),
        1
    ) AS percentage
FROM jobs
GROUP BY work_mode
ORDER BY total_jobs DESC;


-- 8. Median salary by experience level
SELECT
    experience_level,
    COUNT(*) AS total_jobs,
    COUNT(salary_midpoint) AS jobs_with_salary,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY salary_midpoint)::NUMERIC,
        0
    ) AS median_salary
FROM jobs
GROUP BY experience_level
ORDER BY median_salary DESC;





