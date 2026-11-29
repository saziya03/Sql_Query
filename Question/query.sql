
select * from employeee

--Display employees with their ROW_NUMBER based on salary.
select emp_name, row_number() over(order by salary desc) as salary_rank from employeee

--Find the second-highest distinct salary using DENSE_RANK.
select emp_name, salary from (select emp_name ,salary,dense_rank() over(order by salary desc) as second_highest_salary from Employeee) t where second_highest_salary = 2;

--Find the top 2 highest-paid employees in each department.
select emp_name , salary,dept  from( select emp_name, salary , dept , dense_rank() over(partition by dept order by salary desc) as highest_paid from Employeee ) t where highest_paid <= 2

-- Rank employees department-wise using RANK().
select emp_name, dept, rank() over(partition by dept order by salary) as dept_wise_rank from employeee

--Find employees earning more than their department's average salary.
select emp_name ,dept , salary from  ( select emp_name , dept ,salary, avg(salary) over(partition by dept order by salary ) as dept_avg from employeee  ) t where salary > dept_avg; 