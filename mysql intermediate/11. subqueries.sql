-- subqueries

SELECT *
FROM employee_demographics
WHERE employee_id IN 
				(SELECT employee_id # only 1 column can be returned
					FROM employee_salary
					WHERE dept_id = 1);
                    
SELECT first_name, salary,
(SELECT AVG(salary)
	FROM employee_salary) AS avg_salary
FROM employee_salary;


SELECT AVG(`MAX(age)`) # use back ticks ` to refer to the column name if not aliased
FROM 
(SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender) AS agg_table;