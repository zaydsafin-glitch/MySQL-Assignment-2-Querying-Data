DROP DATABASE IF EXISTS employee;

CREATE DATABASE employee;

USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);

ALTER TABLE Employees
ADD email VARCHAR(100);

ALTER TABLE Employees
MODIFY designation VARCHAR(255);

ALTER TABLE Employees
DROP COLUMN age;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;

TRUNCATE TABLE Employees;

DROP TABLE Employees;

DROP DATABASE employee;

DROP DATABASE IF EXISTS employee;

CREATE DATABASE employee;

USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

INSERT INTO Location (location) VALUES
('Bangalore'),
('Chennai'),
('Kochi'),
('Mumbai');

INSERT INTO Employees
(employee_id, employee_name, gender, age, designation,
department_id, location_id, salary)
VALUES
(101, 'Rahul', 'M', 25, 'Data Analyst', 1, 1, 35000),
(102, 'Priya', 'F', 28, 'HR Manager', 2, 2, 45000),
(103, 'Arun', 'M', 30, 'Accountant', 3, 3, 40000),
(104, 'Sneha', 'F', 24, 'Marketing Executive', 4, 4, 30000);

SELECT * FROM Departments;

SELECT * FROM Location;

SELECT * FROM Employees;

DESC Departments;

DESC Location;

DESC Employees;

USE employee;

INSERT INTO Departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Sales');

INSERT INTO Location (location) VALUES
('Bangalore'),
('Chennai'),
('Kochi'),
('Mumbai'),
('Delhi');

INSERT INTO Employees
(employee_id, employee_name, gender, age, hire_date, designation,
department_id, location_id, salary)
VALUES
(101, 'Rahul', 'M', 25, '2015-05-10', 'Data Analyst', 1, 1, 60000),
(102, 'Priya', 'F', 28, '2018-03-15', 'HR Manager', 2, 2, 45000),
(103, 'Arun', 'M', 32, '2016-07-20', 'Accountant', 3, 3, 55000),
(104, 'Sneha', 'F', 24, '2018-06-12', 'Business Analyst', 1, 4, 48000),
(105, 'Vijay', 'M', 35, '2014-02-18', 'Finance Manager', 3, 5, 75000),
(106, 'Anjali', 'F', 27, '2019-09-25', 'Data Analyst', 1, 1, 65000),
(107, 'Kiran', 'M', 29, '2018-11-05', NULL, 4, 2, 40000),
(108, 'Meera', 'F', 26, '2017-04-10', 'HR Executive', 2, 3, 38000),
(109, 'Ajay', 'M', 31, '2015-08-14', 'Sales Executive', 5, 4, 52000),
(110, 'Divya', 'F', 23, '2020-01-20', 'Data Analyst', 1, 5, 58000),
(111, 'Ravi', 'M', 40, '2013-12-10', 'Accountant', 3, 1, 70000),
(112, 'Neha', 'F', 29, '2018-08-22', 'Business Analyst', 1, 2, 62000);

SELECT DISTINCT salary
FROM Employees;

SELECT
    age AS Employee_Age,
    salary AS Employee_Salary
FROM Employees;

SELECT *
FROM Employees
WHERE salary > 50000
AND hire_date < '2016-01-01';

SELECT *
FROM Employees
WHERE designation IS NULL;

UPDATE Employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

SELECT *
FROM Employees
ORDER BY department_id ASC, salary DESC;

SELECT *
FROM Employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date ASC
LIMIT 5;

SELECT SUM(e.salary) AS Total_Finance_Salary
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

SELECT MIN(age) AS Minimum_Age
FROM Employees;

SELECT
    l.location,
    MAX(e.salary) AS Maximum_Salary
FROM Employees e
JOIN Location l
ON e.location_id = l.location_id
GROUP BY l.location;

SELECT
    designation,
    AVG(salary) AS Average_Salary
FROM Employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3;

SELECT
    l.location,
    AVG(e.age) AS Average_Age
FROM Location l
JOIN Employees e
ON l.location_id = e.location_id
WHERE e.gender = 'F'
GROUP BY l.location_id, l.location
HAVING AVG(e.age) < 30;

SELECT
    e.employee_name,
    e.designation,
    d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;

SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    l.location,
    e.employee_name
FROM Employees e
RIGHT JOIN Location l
ON e.location_id = l.location_id;
