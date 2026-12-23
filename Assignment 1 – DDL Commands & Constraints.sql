# DDL COMMANDS 
-- 1. TABLE CREATION
CREATE DATABASE employee;
USE employee;
CREATE TABLE departments (
	department_id INT,
    department_name VARCHAR(100)
);
CREATE TABLE location (
	location_id INT,
    location VARCHAR(30)
);
CREATE TABLE employees (
	employee_id INT,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2)
);

-- TABLE Alteration
ALTER TABLE employees ADD email VARCHAR(100);
ALTER TABLE employees MODIFY designation VARCHAR(200);
ALTER TABLE employees DROP COLUMN age;
ALTER TABLE employees RENAME COLUMN hire_date to date_of_joining;

-- Table Renaming 
RENAME TABLE departments TO Departments_Info;
RENAME TABLE location to Locations;

-- Table Truncation
TRUNCATE TABLE employees;

-- Database & Table Dropping
DROP TABLE employees;
DROP DATABASE employee;

-----------------------------------------------------
# Constraints
-- Database Recreation
CREATE DATABASE employee;
USE employee;

-- Departments Table
CREATE TABLE Departments(
	department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Location Table
CREATE TABLE Location (
	location_id INT PRIMARY KEY AUTO_INCREMENT,
	location VARCHAR(30) NOT NULL UNIQUE
);

-- Employees Table
CREATE TABLE employees (
	employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK(age >= 18),
    hire_date DATE DEFAULT(current_date()),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);
    


