/* need to look at specific types of jobs → Add conditions in the
WHERE
a. I only want to look at data analyst jobs.
clause.
b. And look at jobs that are remote Location is anywhere.
c. And I only want to look at jobs where there is a average yearly salary → salary_year_avg needs to not be null.
*/


SELECT
       skills,
    COUNT(skills_job_dim.skill_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
       job_title_short = 'Data Analyst' AND
       job_work_from_home= TRUE
GROUP BY
       skills
ORDER BY
       demand_count DESC   
LIMIT 10;