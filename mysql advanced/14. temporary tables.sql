-- temporary tables
-- storing intermediate results for complex queries
-- to manipulate data before inserting into a permanent table

CREATE TEMPORARY TABLE temp_table
(
first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);

SELECT *
FROM temp_table;

INSERT INTO temp_table
VALUES ('Ecesu', 'Ozciftci', 'Death of a Superhero');

SELECT *
FROM temp_table;

-- 2nd way
SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salary_over_50k;

-- temp tables will last within the session you're in, even in a new window
