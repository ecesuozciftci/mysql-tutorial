--  JOINS

SELECT * 
FROM employee_demographics;

SELECT * 
FROM employee_salary;

SELECT * 
FROM employee_demographics d
INNER JOIN employee_salary s
	ON d.employee_id = s.employee_id;

SELECT d.employee_id, age, occupation
FROM employee_demographics d
INNER JOIN employee_salary s
	ON d.employee_id = s.employee_id;

-- outer joins
SELECT *
FROM employee_demographics d
LEFT JOIN employee_salary s # = LEFT OUTER
	ON d.employee_id = s.employee_id;

SELECT *
FROM employee_demographics d
RIGHT JOIN employee_salary s # RIGHT OUTER
	ON d.employee_id = s.employee_id;

-- self join
SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id;
    
SELECT emp1.employee_id AS emp_santa, 
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp, 
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id;
    
-- joining multiple tables together
SELECT *
FROM employee_demographics d
INNER JOIN employee_salary s
	ON d.employee_id = s.employee_id;

SELECT *
FROM parks_departments; # reference table

SELECT *
FROM employee_demographics d
INNER JOIN employee_salary s
	ON d.employee_id = s.employee_id
INNER JOIN parks_departments pd
	ON s.dept_id = pd.department_id;


    
