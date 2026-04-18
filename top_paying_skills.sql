SELECT
    s.skills,
    ROUND(AVG(j.salary_year_avg), 2) AS avg_salary
FROM
    job_postings_fact j
INNER JOIN
    skills_job_dim sj
ON
    j.job_id = sj.job_id
INNER JOIN
    skills_dim s
ON
    sj.skill_id = s.skill_id
WHERE
    j.job_title_short = 'Data Analyst' AND
    j.salary_year_avg IS NOT NULL
GROUP BY
    s.skills
ORDER BY
    avg_salary DESC;
