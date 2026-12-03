CREATE DATABASE IF NOT EXISTS join_practice;

USE join_practice;

CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);

INSERT INTO departments VALUES
(10, "IT", "Noida"), (20, "HR", "Delhi"),
(30,"Sales", "Noida"), (40,"Finance", "Delhi"),
(50, "Marketing", "Gurugram");

INSERT INTO employees VALUES
(101, "Amit", 10, 65000, NULL),
(102, "Neha", 10, 50000, 101),
(103, "Ravi", 20, 45000, NULL),
(104, "Priya", 20, 55000, 103),
(105, "Karan", 30, 40000, NULL),
(106, "Simran", NULL, 35000, 101),
(107, "Anjali", 10, 65000, 101),
(108, "Vikram", NULL, 42000, NULL);

# HR wants employees who belong to a department. Display their names and department names.
SELECT employees.employee_name,departments.department_name
FROM employees INNER JOIN departments
ON employees.department_id = departments.department_id;

#HR wants every employee, including those without a department.
SELECT employees.employee_name,departments.department_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id;

#Management wants every department, including empty departments, with employee names.
SELECT employees.employee_name, departments.department_name
FROM employees
RIGHT JOIN departments
ON employees.department_id = departments.department_id;

#Find employees who have not been assigned any department.
SELECT employees.employee_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id
WHERE employees.department_id IS NULL;

#Find departments that have no employees.
SELECT
    d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

#Find employees working in Noida-based departments.
SELECT employees.employee_name,departments.department_name
FROM departments
LEFT JOIN employees
ON  departments.department_id= employees.department_id 
WHERE departments.location = "NOIDA";

#Find IT employees earning more than 55,000.
SELECT employees.employee_name, departments.department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.department_name = 'IT'
AND employees.salary > 55000;

#Show employee names, department names and salaries, highest salary first.
SELECT employees.employee_name, departments.department_name,employees.salary
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
ORDER BY employees.salary DESC;

#Display every possible employee-department pairing for a planning exercise.
SELECT employees.employee_name, departments.department_name
FROM employees
CROSS JOIN departments;

#Show all employees and departments, including unmatched records on both sides.
select 
      e.employee_name,
	  d.department_name
from employees e
left join departments d
on e.department_id = d.department_id

union

select 
      e.employee_name,
      d.department_name
from employees e
right join departments d
on e.department_id = d.department_id;

#11. Count employees in each department, including empty departments.
SELECT departments.department_name, COUNT(employees.employee_id) AS total_employees
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
GROUP BY departments.department_name;

#Calculate each department’s total salary expense, showing zero for empty departments.
SELECT
    d.department_name,
    COALESCE(SUM(e.salary), 0) AS total_salary_expense
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

#Find departments with at least two employees.
SELECT departments.department_name, COUNT(employees.employee_id) AS total_employees
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
GROUP BY departments.department_name
HAVING COUNT(employees.employee_id) >=2;

#Find the average salary for each department with employees.
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

#Find the highest-paid employee(s) in each department, including ties.
SELECT
    employees.employee_name,
    departments.department_name,
    employees.salary
FROM employees 
INNER JOIN departments 
ON employees.department_id = departments.department_id
WHERE employees.salary = (
    SELECT MAX(employees2.salary)
    FROM employees employees2
    WHERE employees2.department_id = employees.department_id
);

#Find employees earning more than their department average.
SELECT
    employees.employee_name,
    departments.department_name,
    employees.salary
FROM employees 
INNER JOIN departments 
ON employees.department_id = departments.department_id
WHERE employees.salary > (
    SELECT AVG(employees2.salary)
    FROM employees employees2
    WHERE employees2.department_id = employees.department_id
);

#Display every employee with their manager name, including employees without a manager.
SELECT
    e.employee_name AS employee_name,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

#Find pairs of employees working in the same department without duplicate or reversed pairs.
SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id
INNER JOIN departments d
ON e1.department_id = d.department_id;

#Show all departments and only employees earning over 50,000, retaining departments with no qualifying employee.
 SELECT
    departments.department_name,
    employees.employee_name,
    employees.salary
FROM departments 
LEFT JOIN employees 
ON departments.department_id = employees.department_id
AND employees.salary > 50000;

#Find managers with at least two direct reports.
SELECT
    m.employee_name AS manager_name,
    COUNT(e.employee_id) AS total_reports
FROM employees m
INNER JOIN employees e
ON m.employee_id = e.manager_id
GROUP BY m.employee_id, m.employee_name
HAVING COUNT(e.employee_id) >= 2;

