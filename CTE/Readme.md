# SQL CTE (Common Table Expressions) Practice

Welcome to my **SQL CTE Practice Repository!** 🚀

This folder contains SQL practice questions and solutions based on **Common Table Expressions (CTEs)**. The goal is to understand how CTEs work, write clean and readable SQL queries, and solve real-world data analysis problems.

## 🎯 What is a CTE?

A Common Table Expression (CTE) is a temporary named result set that we can define using the `WITH` keyword and use within a SQL query.

CTEs make complex SQL queries easier to read, understand, and maintain.

## 📚 Topics Covered

- Introduction to CTEs
- WITH Clause
- Single CTE
- Multiple CTEs
- CTE with WHERE Clause
- CTE with GROUP BY
- CTE with HAVING
- CTE with JOIN
- CTE with Aggregate Functions
- CTE with Subqueries
- CTE with CASE WHEN
- CTE with Window Functions
- Recursive CTEs
- Real-world SQL interview problems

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

## 🔥 Example: Find the Second Highest Salary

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

**Explanation:**
- `WITH` creates a temporary result set.
- `DENSE_RANK()` assigns ranks based on salary.
- `ORDER BY salary DESC` ranks the highest salary first.
- `salary_rank = 2` returns the second-highest distinct salary.

## 🛠️ Tools & Technologies

- SQL
- MySQL
- SQL Server
- SQL Server Management Studio (SSMS)

## 🎯 Learning Objectives

- Write readable and structured SQL queries.
- Break complex queries into smaller steps.
- Understand CTE execution and usage.
- Solve intermediate and advanced SQL problems.
- Prepare for Data Analyst and SQL Developer interviews.

## 💼 Interview Preparation

CTEs are commonly useful for solving:

- Second and third highest salary problems.
- Department-wise salary analysis.
- Duplicate record identification.
- Ranking and analytical problems.
- Employee and department comparisons.
- Multi-step data analysis queries.


⭐ If you find this repository helpful, feel free to explore and connect!
