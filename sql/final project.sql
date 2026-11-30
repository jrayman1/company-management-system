
-- =====================================================
-- COMPANY MANAGEMENT SYSTEM
-- Database: company_management_db
-- MySQL 8.0+
-- =====================================================


-- 1. DATABASE SETUP
 CREATE DATABASE company_management_db_test;
USE company_management_db_test;


-- =====================================================
-- 2. TABLE CREATION
-- =====================================================

-- Departments Table
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE
);


-- Employees Table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT NOT NULL,

    CONSTRAINT chk_employee_salary
    CHECK (salary >= 0),

    INDEX idx_employee_department (department_id),

    CONSTRAINT fk_employee_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- Projects Table
CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    budget DECIMAL(12,2) NOT NULL,

    CONSTRAINT chk_project_budget
    CHECK (budget >= 0)
);


-- Employee Projects Junction Table
CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    assigned_date DATE NOT NULL,

    PRIMARY KEY (employee_id, project_id),

    CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id),

    CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id)
    REFERENCES projects(project_id)
);


-- =====================================================
-- 3. INSERT SAMPLE DATA
-- =====================================================

-- Departments
INSERT INTO departments (department_name)
VALUES
('IT'),
('HR'),
('Sales'),
('Finance'),
('marketing');


-- Employees
-- Final data: 7 employees
-- Ahmed's salary: 12500
-- Salma is excluded (deleted previously)

INSERT INTO employees
(firstname, lastname, email, salary, hire_date, department_id)
VALUES
('Ahmed', 'Ali', 'ahmed.ali@company.com', 12500, '2026-01-10', 1),
('Sara', 'Mohamed', 'sara.mohamed@company.com', 10000, '2026-02-15', 2),
('Omar', 'Hassan', 'omar.hassan@company.com', 15000, '2026-03-01', 1),
('Mona', 'Samir', 'mona.samir@company.com', 11000, '2026-03-20', 4),
('Youssef', 'Adel', 'youssef.adel@company.com', 13000, '2026-04-05', 3),
('Nour', 'Ahmed', 'nour.ahmed@company.com', 9000, '2026-04-15', 5),
('Amr', 'Khaled', 'amr.khaled@company.com', 14000, '2026-05-01', 1);


-- Projects
INSERT INTO projects (project_name, start_date, budget)
VALUES
('Website Development', '2026-01-15', 50000),
('Mobile Application', '2026-02-01', 80000),
('Cloud Migration', '2026-03-10', 100000),
('CRM System', '2026-04-01', 65000);


-- Employee Project Assignments
-- Final data: 10 assignments

INSERT INTO employee_projects
(employee_id, project_id, assigned_date)
VALUES
(1, 1, '2026-01-20'),
(1, 3, '2026-03-15'),
(2, 2, '2026-02-05'),
(3, 1, '2026-01-25'),
(3, 3, '2026-03-20'),
(4, 4, '2026-04-05'),
(5, 2, '2026-02-10'),
(6, 4, '2026-04-10'),
(7, 1, '2026-01-30'),
(7, 3, '2026-03-25');


-- =====================================================
-- 4. DATABASE VIEW
-- =====================================================

CREATE VIEW employee_details AS
SELECT
    e.employee_id,
    e.firstname,
    e.lastname,
    e.email,
    e.salary,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id;


-- =====================================================
-- 5. BASIC DATA RETRIEVAL
-- =====================================================

-- View all employees
SELECT *
FROM employees;


-- Employee details with department names
SELECT
    e.employee_id,
    e.firstname,
    e.lastname,
    e.salary,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id;


-- Employees earning more than 11000
SELECT
    e.firstname,
    e.lastname,
    e.salary,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
WHERE e.salary > 11000;


-- Employees earning above company average
SELECT
    firstname,
    lastname,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- Employees assigned to projects
SELECT
    e.firstname,
    e.lastname,
    p.project_name,
    ep.assigned_date
FROM employees AS e
INNER JOIN employee_projects AS ep
ON e.employee_id = ep.employee_id
INNER JOIN projects AS p
ON ep.project_id = p.project_id;


-- =====================================================
-- 6. AGGREGATE FUNCTIONS
-- =====================================================

-- Highest and lowest salaries
SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;


-- Total company salary
SELECT
    SUM(salary) AS total_salary
FROM employees;


-- Average salary per department
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments AS d
INNER JOIN employees AS e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;


-- Departments with average salary above 11000
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments AS d
INNER JOIN employees AS e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 11000;


-- =====================================================
-- 7. LEFT JOIN REPORTS
-- =====================================================

-- All departments and their employees
SELECT
    d.department_name,
    e.firstname,
    e.lastname
FROM departments AS d
LEFT JOIN employees AS e
ON d.department_id = e.department_id;


-- Employee count per department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments AS d
LEFT JOIN employees AS e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;


-- =====================================================
-- 8. ORDERING AND CASE
-- =====================================================

-- Lowest two salaries
SELECT
    firstname,
    lastname,
    salary
FROM employees
ORDER BY salary ASC
LIMIT 2;


-- Highest three salaries
SELECT
    firstname,
    lastname,
    salary
FROM employees
ORDER BY salary DESC
LIMIT 3;


-- Salary classification
SELECT
    firstname,
    lastname,
    salary,
    CASE
        WHEN salary >= 13000 THEN 'High Salary'
        WHEN salary >= 10000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_level
FROM employees;


-- =====================================================
-- 9. FINAL BUSINESS REPORTS
-- =====================================================

-- REPORT 1: DEPARTMENT PERFORMANCE

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    AVG(e.salary) AS average_salary,
    SUM(e.salary) AS total_salary
FROM departments AS d
LEFT JOIN employees AS e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salary DESC;


-- REPORT 2: PROJECT PERFORMANCE

-- Total salary represents the salaries of employees
-- assigned to each project, not actual project expenses.

SELECT
    p.project_name,
    p.budget,
    COUNT(e.employee_id) AS total_employees,
    COALESCE(SUM(e.salary), 0) AS total_salary
FROM projects AS p
LEFT JOIN employee_projects AS ep
ON p.project_id = ep.project_id
LEFT JOIN employees AS e
ON ep.employee_id = e.employee_id
GROUP BY p.project_id, p.project_name, p.budget
ORDER BY total_employees DESC;


-- REPORT 3: EMPLOYEE WORKLOAD

SELECT
    e.employee_id,
    e.firstname,
    e.lastname,
    COUNT(ep.project_id) AS total_projects
FROM employees AS e
LEFT JOIN employee_projects AS ep
ON e.employee_id = ep.employee_id
GROUP BY e.employee_id, e.firstname, e.lastname
ORDER BY total_projects DESC;


-- REPORT 4: EMPLOYEE SALARY RANKING

SELECT
    employee_id,
    firstname,
    lastname,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;


-- REPORT 5: COMPANY OVERVIEW

SELECT
    (SELECT COUNT(*) FROM employees)
        AS total_employees,

    (SELECT COUNT(*) FROM departments)
        AS total_departments,

    (SELECT COUNT(*) FROM projects)
        AS total_projects,

    (SELECT SUM(salary) FROM employees)
        AS total_salary,

    (SELECT AVG(salary) FROM employees)
        AS average_salary,

    (SELECT MAX(salary) FROM employees)
        AS highest_salary,

    (SELECT MIN(salary) FROM employees)
        AS lowest_salary,

    (SELECT SUM(budget) FROM projects)
        AS total_projects_budget;


-- =====================================================
-- END OF PROJECT
-- =====================================================
USE company_management_db_test;

SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM employee_projects;