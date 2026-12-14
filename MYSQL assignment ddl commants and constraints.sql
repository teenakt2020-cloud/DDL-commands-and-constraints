CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- adding new column email
ALTER TABLE employees
ADD COLUMN email VARCHAR(255);

-- modifing designation from VARCHAR(100) to VARCHAR(255)
ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(255);

-- Drop age column
ALTER TABLE employees
DROP COLUMN age;

-- Rename hire_date
ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;

-- table renaming
RENAME TABLE departments TO departments_info,
             location TO locations;
             
-- truncating table 
TRUNCATE TABLE employees;

-- database and table dropping
DROP TABLE employees;
DROP DATABASE employee;		

-- database recreation
CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT NOT NULL,
    hire_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    CONSTRAINT chk_employees_age CHECK (age >= 18),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);
