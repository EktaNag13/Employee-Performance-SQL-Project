CREATE DATABASE employee;
USE employee;
show tables;

/* ============================
Employee List with Department
============================== */

SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT
FROM emp_record_table;

/* ============================
Employees by Performance Rating
============================== */

///-- Less than 2--///
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING < 2;

///-- Between 2 and 4--///
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING BETWEEN 2 AND 4;

///-- Greater than 4--///
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING > 4;

/* ============================
Employees in Leadership Roles
============================== */

SELECT EMP_ID, FIRST_NAME, ROLE, DEPT
FROM emp_record_table
WHERE ROLE IN ('Manager','President','CEO');


/* ============================
Employee Ratings by Department
============================== */

SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT,
EMP_RATING,
MAX(EMP_RATING) OVER (PARTITION BY DEPT) AS MAX_DEPT_RATING
FROM emp_record_table;


/* ============================
Minimum and Maximum Salary by Role
============================== */

SELECT ROLE,
MIN(SALARY) AS MIN_SALARY,
MAX(SALARY) AS MAX_SALARY
FROM emp_record_table
GROUP BY ROLE;


/* ============================
Rank Employees By Experience
============================== */

SELECT EMP_ID, FIRST_NAME, EXP,
RANK() OVER (ORDER BY EXP DESC) AS EXPERIENCE_RANK
FROM emp_record_table;


 /* ====================================
View for Employees with Salary > 6000
======================================== */

CREATE VIEW high_salary_employees AS
SELECT EMP_ID, FIRST_NAME, LAST_NAME, COUNTRY, SALARY
FROM emp_record_table
WHERE SALARY > 6000;
SELECT * 
FROM high_salary_employees;

/* =============================================
View of High Salary Employees Across Countries
=============================================== */

CREATE VIEW country_salary_view AS
SELECT EMP_ID, FIRST_NAME, LAST_NAME, COUNTRY, SALARY
FROM emp_record_table
WHERE SALARY > 6000;
SELECT * 
FROM country_salary_view;

/* =============================================
Index for Fast Search of Employee 'Eric'
=============================================== */

CREATE INDEX idx_firstname
ON emp_record_table(FIRST_NAME(50));
SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

/* =======================================
Average Salary Distribution by Location
========================================= */

SELECT CONTINENT, COUNTRY,
AVG(SALARY) AS AVG_SALARY
FROM emp_record_table
GROUP BY CONTINENT, COUNTRY;




