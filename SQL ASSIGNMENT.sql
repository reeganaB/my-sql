CREATE DATABASE employee;
USE employee; 

CREATE TABLE Departments(
department_id INT ,
department_name VARCHAR(100)
);

CREATE TABLE Location(
location_id INT ,
location VARCHAR(30)
);

CREATE TABLE Employees(
employee_id INT,
employee_name VARCHAR(50),
gender VARCHAR(5),
age INT,
hire_date DATE,
designation VARCHAR(100),
department_id INT,
location_id INT,
salary DECIMAL(10,2)
);
 
ALTER TABLE employees
ADD COLUMN email VARCHAR(100);
ALTER TABLE employees
MODIFY COLUMN designation varchar(255);
ALTER TABLE employees
DROP COLUMN age;
ALTER TABLE employees
RENAME COLUMN hire_date to date_of_joining;

ALTER TABLE Departments
RENAME to Departments_Info;
ALTER TABLE Location
RENAME to Locations;

TRUNCATE TABLE  Employees;

DROP TABLE Employees;
DROP DATABASE employee;

CREATE DATABASE employee;
use employee;

CREATE TABLE Departments(
department_id INT PRIMARY KEY,
department_name VARCHAR(100)UNIQUE NOT NULL
 );

CREATE TABLE Locations(
location_id INT AUTO_INCREMENT PRIMARY KEY,
location VARCHAR(30)UNIQUE NOT NULL
);

CREATE TABLE employees(
employee_id INT AUTO_INCREMENT PRIMARY KEY,
employee_name VARCHAR(50) NOT NULL,
gender ENUM('M','F'),
age INT CHECK (age>=18),
hire_date DATE DEFAULT (CURRENT_DATE),
designation VARCHAR(100),
department_id INT,
location_id INT,
salary DECIMAL(10,2),
FOREIGN KEY (department_id) REFERENCES departments(department_id),
FOREIGN KEY (location_id) REFERENCES locations(location_id)
);
