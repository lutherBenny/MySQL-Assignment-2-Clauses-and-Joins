# MySQL Assignment 2 – Clauses and Joins

## 📌 Project Overview

This repository contains MySQL Assignment 2, focusing on SQL clauses, aggregate functions, grouping, filtering, sorting, and different types of joins.

The assignment uses an Employee Database containing three tables: Employees, Departments, and Locations.

## 🎯 Objectives

- Understand and practice SQL clauses.
- Retrieve and filter records using WHERE.
- Sort records using ORDER BY.
- Limit query results using LIMIT.
- Apply aggregate functions such as SUM(), MIN(), MAX(), AVG(), and COUNT().
- Group records using GROUP BY.
- Filter grouped results using HAVING.
- Understand and implement INNER JOIN, LEFT JOIN, and RIGHT JOIN.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## 📂 Database Structure

Database Name: `employee`

Tables:

1. **employees** – Employee details, gender, age, hire date, designation, department ID, location ID, and salary.
2. **departments** – Department ID and department name.
3. **locations** – Location ID and location name.

## 📚 Topics Covered

### 1. SQL Clauses and Filtering
- DISTINCT
- Alias (AS)
- WHERE
- AND
- ORDER BY
- LIMIT

### 2. Aggregate Functions
- SUM()
- MIN()
- MAX()
- AVG()
- COUNT()

### 3. GROUP BY
- Maximum salary for each location.
- Average salary for each designation containing the word 'Analyst'.

### 4. HAVING
- Find departments with fewer than 3 employees.
- Find locations with female employees whose average age is below 30.

### 5. SQL Joins

| Join Type | Description |
|---|---|
| INNER JOIN | Retrieve matching employee and department records. |
| LEFT JOIN | Display all departments and their employee counts, including departments without employees. |
| RIGHT JOIN | Display all locations and their assigned employees. |

## 📊 Key Learning Outcomes

- Improved SQL query-writing skills.
- Practical understanding of data filtering and sorting.
- Experience using aggregate functions.
- Understanding of GROUP BY and HAVING clauses.
- Hands-on experience with different SQL JOIN operations.
- Improved relational database querying skills.

