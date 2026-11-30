-- MYSQL ASSIGNMENT 2 - QUERYING DATA

-- Database Selection
USE employee;

SHOW TABLES;
DESCRIBE employees;
SELECT * FROM employees;

-- PHASE 1: DATABASE PREPARATION

-- STEP 1: ADD DESIGNATION AND SALARY COLUMNS

ALTER TABLE employees
ADD COLUMN designation VARCHAR(100),
ADD COLUMN salary INT;

DESCRIBE employees;


-- STEP 2: CHECK EXISTING RECORDS

SELECT COUNT(*) AS Total_Departments
FROM departments;

SELECT COUNT(*) AS Total_Locations
FROM locations;

SELECT COUNT(*) AS Total_Employees
FROM employees;

-- CHECK RECORD COUNTS IN ALL TABLES

SELECT 'Departments' AS Table_Name, COUNT(*) AS Total_Records
FROM departments

UNION ALL

SELECT 'Locations', COUNT(*)
FROM locations

UNION ALL

SELECT 'Employees', COUNT(*)
FROM employees;

-- STEP 2: INSERT DEPARTMENT DATA

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

SELECT * FROM departments;

-- DISPLAY DEPARTMENTS IN ASCENDING ORDER

SELECT *
FROM departments
ORDER BY department_id ASC;

-- STEP 3: INSERT LOCATION DATA

INSERT INTO locations (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

SELECT * FROM locations;
SELECT * FROM locations ORDER BY location_id ASC;

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

SELECT * FROM employees;

-- QUESTION 1: DISTINCT VALUES
-- Retrieve unique salaries from Employees table

SELECT DISTINCT salary FROM employees ORDER BY salary;

-- QUESTION 2: ALIAS (AS)
-- Rename age and salary columns

SELECT 
      age AS Employee_Age,
      salary AS Employee_Salary
FROM employees;      

-- QUESTION 3: WHERE CLAUSE & OPERATORS
-- Retrieve employees earning more than 50000
-- and hired before 2016-01-01

SELECT * FROM employees 
WHERE salary > 50000 AND hire_date < '2016-01-01';

-- QUESTION 4: UPDATE STATEMENT
-- Update missing designation

UPDATE employees 
SET designation = 'Data Scientist'
WHERE employee_id = 5004;

SELECT * FROM employees 


-- SORTING AND GROUPING DATA
-- QUESTION 1: ORDER BY

SELECT * FROM employees ORDER BY department_id ASC, salary DESC;
SELECT * FROM employees;

-- QUESTION 2: LIMIT
-- Display first 5 employees hired in 2018

SELECT * FROM employees 
WHERE hire_date >= '2018-01-01' 
AND hire_date < '2019-01-01'
ORDER BY hire_date ASC 
LIMIT 5;

SELECT *
FROM departments


-- QUESTION 3(a): AGGREGATE FUNCTIONS
-- Calculate total salary in Finance department

SELECT SUM(salary) AS Total_Finance_Salary
FROM employees
WHERE department_id = 7;


-- QUESTION 3(b): AGGREGATE FUNCTIONS
-- Find the minimum age among all employees

SELECT MIN(age) AS Minimum_Age
FROM employees;


-- QUESTION 4(a): GROUP BY
-- Find the maximum salary for each location

SELECT 
      location_id,
      MAX(salary) AS Maximum_salary
      FROM employees
      GROUP BY location_id
      ORDER BY location_id ASC;

-- QUESTION 4(b): GROUP BY
-- Calculate average salary for Analyst designations

SELECT
    designation,
    AVG(salary) AS Average_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation
ORDER BY designation ASC;


-- QUESTION 5(a): HAVING
-- Find departments with less than 3 employees

SELECT
    department_id,
    COUNT(*) AS Total_Employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) < 3
ORDER BY department_id ASC;

-- QUESTION 5(b): HAVING
-- Find locations with female employees whose average age is below 30

SELECT
    location_id,
    AVG(age) AS Average_Age
FROM employees
WHERE gender = 'F'
GROUP BY location_id
HAVING AVG(age) < 30
ORDER BY location_id ASC;

-- QUESTION 6(a): INNER JOIN
-- Display employee names, designations and department names

SELECT
    e.employee_name,
    e.designation,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.employee_id ASC;


-- QUESTION 6(b): LEFT JOIN
-- List all departments with total employee count

SELECT
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id ASC;


-- QUESTION 6(c): RIGHT JOIN
-- Display all locations with employee names

SELECT
    l.location_id,
    l.location,
    e.employee_name
FROM employees e
RIGHT JOIN locations l
ON e.location_id = l.location_id
ORDER BY l.location_id ASC;







