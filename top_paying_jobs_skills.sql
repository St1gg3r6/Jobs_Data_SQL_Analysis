WITH top_paying_jobs AS (
    SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_location = 'Anywhere'
ORDER BY
    salary_year_avg DESC
LIMIT
    10
)

SELECT
    j.job_id,
    j.job_title,
    j.salary_year_avg,
    sd.skills
FROM
    top_paying_jobs j
INNER JOIN
    skills_job_dim sj
ON
    j.job_id = sj.job_id
INNER JOIN
    skills_dim sd
ON
    sj.skill_id = sd.skill_id
ORDER BY
    j.salary_year_avg DESC;