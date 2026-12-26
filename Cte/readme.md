# SQL CTE (Common Table Expressions) – Practice

Welcome to my **SQL CTE Practice Repository!** 🚀

This folder contains SQL queries and practice problems based on Common Table Expressions (CTEs). The objective is to improve SQL query-writing skills, solve complex database problems, and prepare for Data Analyst technical interviews.

## 🎯 What is a CTE?

A Common Table Expression (CTE) is a temporary named result set defined using the `WITH` keyword. It helps break complex SQL queries into smaller, readable, and reusable steps within a single SQL statement.

## 📚 Topics Covered

- Introduction to CTE
- CTE Syntax and Structure
- Single CTE
- Multiple CTEs
- CTE with WHERE Clause
- CTE with GROUP BY
- CTE with HAVING
- CTE with ORDER BY
- CTE with JOIN
- CTE with Aggregate Functions
- CTE with Subqueries
- CTE with CASE WHEN
- CTE with Window Functions
- Recursive CTE
- Real-World SQL Problems

## 💻 Basic CTE Syntax

```sql
WITH CTE_Name AS (
    SELECT
        column1,
        column2
    FROM table_name
    WHERE condition
)
SELECT *
FROM CTE_Name;
```

## 🔥 Practical SQL Examples

### 1. Find the Second Highest Salary

```sql
WITH SalaryCTE AS (
    SELECT
        salary,
        DENSE_RANK() OVER (
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employees
)
SELECT salary
FROM SalaryCTE
WHERE salary_rank = 2;
```

### 2. Find Employees Earning More Than Average Salary

```sql
WITH AverageSalary AS (
    SELECT AVG(salary) AS avg_salary
    FROM Employees
)
SELECT *
FROM Employees
WHERE salary > (
    SELECT avg_salary
    FROM AverageSalary
);
```

## 🛠️ Tools & Technologies

- SQL
- MySQL
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

## 🎯 Learning Objectives

- Understand CTE concepts and implementation.
- Write clean and readable SQL queries.
- Solve complex SQL problems step by step.
- Work with multiple CTEs and window functions.
- Improve query-solving and analytical skills.
- Prepare for SQL and Data Analyst interviews.

## 💼 Interview Preparation

Important interview problems practiced using CTEs:

- Find the second and third highest salary.
- Find department-wise average salary.
- Identify duplicate records.
- Find employees earning above average salary.
- Rank employees based on salary.
- Find top N records from each department.
- Perform multi-step data analysis.


**Keep Learning | Keep Practicing | Keep Growing 🚀**
