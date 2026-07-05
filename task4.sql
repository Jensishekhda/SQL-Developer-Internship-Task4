CREATE TABLE employee(
	emp_id INT PRIMARY KEY,
	emp_name VARCHAR(50),
	department VARCHAR(30),
	salary DECIMAL(10,2),
	age INT
);
INSERT INTO employee VALUES
(101,'Amit','HR',35000,25),
(102,'Neeha','HR',42000,28),
(103,'Rahul','IT',60000,30),
(104,'Priya','IT',65000,29),
(105,'Sneha','IT',40000,27),
(106,'Riya','IT',70000,31),
(107,'Karan','SALES',40000,27),
(108,'sneha','SALES',45000,26);

SELECT * FROM employee;

SELECT COUNT(*) AS  Total_Employees
FROM employee;

SELECT AVG(salary) AS Avg_Salary
FROM employee;

SELECT MAX(salary) AS Max_Salary
FROM employee;

SELECT MIN(salary) AS Min_salary
FROM employee;

SELECT department,
AVG(salary) AS Average_salary
FROM employee
GROUP BY department;

SELECT department,
AVG(salary)AS Average_Salary
FROM employee
GROUP BY department
HAVING AVG(salary)> 50000;

SELECT SUM(salary) AS Total_Salary
FROM employee;

SELECT COUNT(DISTINCT department) AS Total_Departments
FROM employee;

SELECT department,
ROUND(AVG(salary),2) AS Average_Salary
FROM employee
GROUP BY department;
