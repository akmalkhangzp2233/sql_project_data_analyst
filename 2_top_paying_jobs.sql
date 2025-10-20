WITH top_paying_jobs AS (


    SELECT
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM 
        job_postings_fact
        LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location='Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)
SELECT 
       top_paying_jobs.*,
       skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
        salary_year_avg DESC;

/*
I want to know more about the jobs so let's get relevant job info → Get job_id, job_title, job_location, job_schedule_type, salary_year_avg, job_posted_date columns in the SELECT statement.
A • This lets me know about the job title, location, whether or not it's full-time, and the salary.
B • This is all good to know when exploring jobs.
*/