# Company Management System

## Project Overview
The Company Management System is a relational database project built using MySQL.

The project manages company departments, employees, projects, and employee assignments. It also provides business reports to analyze employee and project data.

## Database Structure

The database contains four main tables:

1. **departments**
   - department_id (Primary Key)
   - department_name (Unique)

2. **employees**
   - employee_id (Primary Key)
   - firstname
   - lastname
   - email (Unique)
   - salary
   - hire_date
   - department_id (Foreign Key)

3. **projects**
   - project_id (Primary Key)
   - project_name
   - start_date
   - budget

4. **employee_projects**
   - employee_id (Primary Key, Foreign Key)
   - project_id (Primary Key, Foreign Key)
   - assigned_date

## Relationships
- One department can have multiple employees.
- One employee can work on multiple projects.
- One project can have multiple employees.
- The employee_projects table manages the many-to-many relationship between employees and projects.

## SQL Concepts & Features
- Database and table creation
- Primary Keys and Foreign Keys
- Constraints: NOT NULL, UNIQUE, CHECK
- INSERT, UPDATE, DELETE
- SELECT, WHERE, ORDER BY, LIMIT
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- Subqueries
- CASE WHEN
- Views
- Indexes and EXPLAIN
- Window Functions (DENSE_RANK)

## Business Reports
The project includes five business reports:

1. Department Performance Report
2. Project Performance Report
3. Employee Workload Report
4. Employee Salary Ranking
5. Company Overview Report

## Sample Data
The database includes:
- 5 Departments
- 7 Employees
- 4 Projects
- 10 Employee-Project Assignments

## How to Run
1. Install MySQL Server and MySQL Workbench.
2. Open the `company_management.sql` file.
3. Execute the SQL script.
4. Explore the database tables and run the business reports.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Author
Mohamed Ayman
