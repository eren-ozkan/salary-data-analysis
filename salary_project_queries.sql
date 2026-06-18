SELECT *
FROM salaries
LIMIT 50;

SELECT COUNT(DISTINCT job_title)
FROM salaries;

SELECT *
FROM salaries
WHERE experience_level = 'Senior';

SELECT *
FROM salaries
ORDER BY salary_in_usd DESC
LIMIT 10;

SELECT experience_level , AVG(salary_in_usd)
FROM salaries
GROUP BY experience_level;

SELECT company_location , COUNT(*) AS employee_count
FROM salaries
GROUP BY company_location
ORDER BY employee_count DESC;

SELECT remote_ratio, AVG(salary_in_usd) AS avg_of_salaries
FROM salaries
GROUP BY remote_ratio
HAVING remote_ratio = 0 OR remote_ratio = 100;

SELECT job_title , COUNT(*) AS employee_count
FROM salaries
GROUP BY job_title
HAVING COUNT(*) >=50;

SELECT DISTINCT experience_level , job_title , salary_in_usd
FROM (
SELECT experience_level , job_title , salary_in_usd , RANK() OVER(PARTITION BY experience_level
	ORDER BY salary_in_usd DESC) AS rank
FROM salaries
) ranked
WHERE rank = 1;

SELECT company_size , AVG(salary_in_usd)
FROM salaries
GROUP BY company_size
ORDER BY AVG(salary_in_usd) DESC;

WITH general_avg AS(
SELECT AVG(salary_in_usd) AS avg_salary
FROM salaries
)
SELECT job_title , ROUND(AVG(salary_in_usd) , 2) AS job_avg
FROM salaries
GROUP BY job_title
HAVING AVG(salary_in_usd) > (SELECT avg_salary FROM general_avg)
ORDER BY job_avg DESC;

SELECT company_location, job_title
FROM(
	SELECT company_location , job_title , ROW_NUMBER() OVER(PARTITION BY company_location 
		ORDER BY COUNT(*) DESC) AS row_num
	FROM salaries
	GROUP BY job_title , company_location
) ranked
WHERE row_num = 1;

SELECT company_size , ROUND(100.0 *SUM(CASE WHEN remote_ratio = 100 THEN 1 ELSE 0 END) / COUNT(*),2) AS remote_percentage
FROM salaries
GROUP BY company_size
ORDER BY remote_percentage DESC;