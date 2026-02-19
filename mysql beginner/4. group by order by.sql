-- GROUP BY

SELECT DISTINCT gender 
FROM employee_demographics;

SELECT gender
FROM employee_demographics
GROUP BY gender;

# if there is no agg. func., the selected att.s must be grouped by
SELECT first_name
FROM employee_demographics
GROUP BY gender;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender;

# group by multiple columns
SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary;

# agg. func.s
SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender;

-- ORDER BY
SELECT *
FROM employee_demographics
ORDER BY first_name ASC; # by default

SELECT *
FROM employee_demographics
ORDER BY gender;

SELECT *
FROM employee_demographics
ORDER BY gender, age;

SELECT *
FROM employee_demographics
ORDER BY gender, age DESC;

SELECT *
FROM employee_demographics
ORDER BY age, gender; # gender is never used in this situation since there are no uniquue fields

# order by column positions
SELECT *
FROM employee_demographics
ORDER BY 5, 4;
