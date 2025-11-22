-- ======================================================================
-- Lab Experiment 04 – Implementation of Different Types of Operators in SQL
-- ======================================================================

-- Step 1: Create Database
DROP DATABASE IF EXISTS OperatorLab;
CREATE DATABASE OperatorLab;
USE OperatorLab;

-- Step 2: Create Tables
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- Additional Tables for Exercise 5: Set Operators
CREATE TABLE Employees2022 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);

CREATE TABLE Employees2023 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);

-- Step 3: Insert Sample Data
INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'),
(1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York');

INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'Finance', 1003);

-- Insert sample data into Employees2022
INSERT INTO Employees2022 (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 27, 58000, 'IT', '2022-05-01', '123 Main St, New York'),
(1002, 'Binay', 44, 78000, 'HR', '2019-07-15', '456 Elm St, Chicago'),
(1005, 'Esha', 30, 62000, 'Finance', '2022-08-10', '321 Maple St, Boston');

-- Insert sample data into Employees2023
INSERT INTO Employees2023 (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2023-05-01', '123 Main St, New York'),
(1003, 'Charlie', 32, 55000, 'Finance', '2023-01-10', '789 Oak St, Los Angeles'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1006, 'Faiz', 29, 70000, 'HR', '2023-03-15', '555 Birch St, Seattle');

-- ======================================================================
-- PRACTICE TASKS
-- ======================================================================

-- ========================
-- Exercise 1: Arithmetic Operators
-- ========================

-- a. Add a bonus (10% of Salary) to each employee's salary.
SELECT EmployeeID, Name, Salary, Salary + (Salary * 0.10) AS SalaryWithBonus FROM Employees;

-- b. Subtract tax (15% of Salary) from each employee's salary.
SELECT EmployeeID, Name, Salary, Salary - (Salary * 0.15) AS SalaryAfterTax FROM Employees;

-- c. Calculate the yearly salary from the monthly salary (Salary * 12).
SELECT EmployeeID, Name, Salary, Salary * 12 AS YearlySalary FROM Employees;

-- d. Find the remainder when employees' ages are divided by 5.
SELECT EmployeeID, Name, Age, Age % 5 AS AgeRemainder FROM Employees;

-- ========================
-- Exercise 2: Logical Operators
-- ========================

-- a. Employees older than 30 and salary greater than 50000.
SELECT * FROM Employees WHERE Age > 30 AND Salary > 50000;

-- b. Employees either in 'HR' department OR salary > 70000.
SELECT * FROM Employees WHERE Department = 'HR' OR Salary > 70000;

-- c. Employees who do NOT live in 'New York'.
SELECT * FROM Employees WHERE Address NOT LIKE '%New York%';

-- ========================
-- Exercise 3: Comparison Operators
-- ========================

-- a. Find employees with salary = 60000.
SELECT * FROM Employees WHERE Salary = 60000;

-- b. List employees not in the 'IT' department.
SELECT * FROM Employees WHERE Department <> 'IT';

-- c. Retrieve employees younger than 25 with salary > 50000.
SELECT * FROM Employees WHERE Age < 25 AND Salary > 50000;

-- ========================
-- Exercise 4: Special Operators
-- ========================

-- a. BETWEEN → List employees with age between 25 and 35.
SELECT * FROM Employees WHERE Age BETWEEN 25 AND 35;

-- b. IN → Find employees working in 'HR', 'IT', or 'Finance'.
SELECT * FROM Employees WHERE Department IN ('HR', 'IT', 'Finance');

-- c. LIKE → Find employees whose names start with 'A'.
SELECT * FROM Employees WHERE Name LIKE 'A%';

-- d. IS NULL → List employees whose address is not available.
SELECT * FROM Employees WHERE Address IS NULL;

-- ========================
-- Exercise 5: Set Operators
-- ========================

-- a. UNION → Retrieve employees from 'HR' department in 2023 and 2022.
SELECT * FROM Employees2023 WHERE Department = 'HR'
UNION
SELECT * FROM Employees2022 WHERE Department = 'HR';

-- b. INTERSECT → Find common employees in 'IT' department across 2022 & 2023.
-- MySQL doesn’t have INTERSECT, so use INNER JOIN workaround
SELECT e2023.*
FROM Employees2023 e2023
INNER JOIN Employees2022 e2022 ON e2023.EmployeeID = e2022.EmployeeID
WHERE e2023.Department = 'IT' AND e2022.Department = 'IT';

-- c. EXCEPT → Find employees who worked in 2023 but not in 2022.
-- MySQL doesn’t have EXCEPT, so use LEFT JOIN / NOT EXISTS workaround
SELECT e2023.*
FROM Employees2023 e2023
LEFT JOIN Employees2022 e2022 ON e2023.EmployeeID = e2022.EmployeeID
WHERE e2022.EmployeeID IS NULL;

-- ======================================================================
-- END OF EXPERIMENT 04
-- ======================================================================