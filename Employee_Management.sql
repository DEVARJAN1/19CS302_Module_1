-- Employee Management and Salary Analysis System
-- SQLite | Sample fictional employee data
PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    hire_date DATE NOT NULL
);
INSERT INTO departments VALUES (1,'IT'),(2,'HR'),(3,'Finance'),(4,'Operations');
INSERT INTO employees VALUES
(101,'Arun',1,45000,'2024-01-15'),
(102,'Priya',2,35000,'2024-03-10'),
(103,'Karthik',1,60000,'2023-06-01'),
(104,'Meena',3,50000,'2024-07-20'),
(105,'Rahul',3,42000,'2025-02-12'),
(106,'Divya',2,40000,'2025-04-05'),
(107,'Vijay',4,38000,'2025-06-10'),
(108,'Anjali',1,55000,'2025-08-15');
-- 1. Display employee records with department names
SELECT e.employee_id,e.employee_name,d.department_name,e.salary,e.hire_date
FROM employees e JOIN departments d ON e.department_id=d.department_id
ORDER BY e.employee_id;
-- 2. Employees earning more than 45000
SELECT employee_name,salary FROM employees WHERE salary>45000 ORDER BY salary DESC;
-- 3. Department-wise employee count and salary analysis
SELECT d.department_name,COUNT(e.employee_id) AS employee_count,
ROUND(AVG(e.salary),2) AS average_salary,COALESCE(SUM(e.salary),0) AS total_salary
FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id
GROUP BY d.department_id,d.department_name ORDER BY total_salary DESC;
-- 4. Highest-paid employee(s)
SELECT employee_name,salary FROM employees WHERE salary=(SELECT MAX(salary) FROM employees);
-- 5. Employees earning above the company average
SELECT employee_name,salary FROM employees WHERE salary>(SELECT AVG(salary) FROM employees);
-- 6. Second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary FROM employees WHERE salary<(SELECT MAX(salary) FROM employees);
-- 7. Demonstrate CRUD operations without changing the original dataset
BEGIN TRANSACTION;
INSERT INTO employees VALUES (109,'Sample Employee',1,30000,'2026-01-01');
UPDATE employees SET salary=33000 WHERE employee_id=109;
SELECT * FROM employees WHERE employee_id=109;
DELETE FROM employees WHERE employee_id=109;
SELECT COUNT(*) AS remaining_employees FROM employees;
COMMIT;
