-- stored procedures

SELECT *
FROM employee_salary
WHERE salary >= 50000;

--  USE `Parks_and_Recreation`; -- to specify the database
CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;

CALL large_salaries();

-- for multiple queries
DELIMITER $$
CREATE PROCEDURE large_salaries_2()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END $$
DELIMITER ;

CALL large_salaries_2();

-- parameters
DELIMITER $$
CREATE PROCEDURE large_salaries_3(employee_id_param INT)
BEGIN
	SELECT salary
	FROM employee_salary
    WHERE employee_id = employee_id_param;
END $$
DELIMITER ;

CALL large_salaries_3(1);
