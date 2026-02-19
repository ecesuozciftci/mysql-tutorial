-- CTEs

WITH cte_example AS
(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)

SELECT *
FROM cte_example;

-- you can only use a cte right after its ccreation
-- this will give an error
SELECT AVG(avg_sal) # avg of male and female salaries
FROM cte_example;

-- subquery example
SELECT *
FROM(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
) subquery_example
;

-- multiple CTEs in one
WITH cte_example AS
(
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date >  ' 1985-01-01'
),
cte_example_2 AS
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT * 
FROM cte_example c1
JOIN cte_example_2 c2
ON c1.employee_id = c2.employee_id;

-- overwriting column names
WITH cte_example (gender, avg_sal, max_sal, min_sal, count_sal) AS
(
SELECT gender, AVG(salary), MAX(salary), MIN(salary), COUNT(salary)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)

SELECT *
FROM cte_example;