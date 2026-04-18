SELECT
    s.skills,
    COUNT(s.skills) AS demand_count
FROM
    job_postings_fact p
INNER JOIN
    skills_job_dim j
ON
    p.job_id = j.job_id
INNER JOIN
    skills_dim s
ON
    s.skill_id = j.skill_id
WHERE
    p.job_title_short = 'Data Analyst'
GROUP BY
    s.skills
ORDER BY
    demand_count DESC
LIMIT
    5;