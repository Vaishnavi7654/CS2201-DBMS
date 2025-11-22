-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Lab Experiment 03: Implementation of different types of SQL functions.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: RANJITHA P 
-- USN: 1RUA24SCS0091
-- SECTION: B
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command

-- # USER(), Host_Name, MySQL_Version, Current_Date_Time
-- 'root@localhost', 'NagarjunaVV', '8.0.41', '2025-03-22 15:57:56'

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- PreCoded Relational Schema and Instance.
-- -----------------------------------------------------------------------------------------------------------------------------------------
CREATE DATABASE DBMS03;
USE  DBMS03;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);

INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Print the Information of the Employee and Order Table. [ Hint: SELECT * FROM TABLENAME ]
-- Write the SQL Query below this line.
SELECT * FROM Employees;
SELECT * FROM Orders;




-- Output: 
-- # EmployeeID, FirstName, LastName, Salary, BirthDate, HireDate
-- '1', 'John', 'Doe', '55000.30', '1985-06-15', '2010-01-20'
-- '2', 'Jane', 'Smith', '65000.50', '1990-08-22', '2012-07-10'
-- '3', 'Alice', 'Johnson', '72000.10', '1982-11-30', '2015-05-25'
-- '4', 'Bob', 'Brown', '48000.90', '1978-03-12', '2018-09-15'

-- # OrderID, OrderDate, TotalAmount, EmployeeID
-- '1', '2024-07-15', '250.00', '1'
-- '2', '2024-08-10', '175.50', '2'
-- '3', '2024-09-01', '300.00', '3'
-- '4', '2024-09-10', '450.75', '1'
-- '5', '2024-08-25', '123.40', '4'

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Number Functions Section
-- ------------------------------------------------------------
/* a. Round Salaries: Round employee salaries to nearest integer */
SELECT FirstName,LastName,salary, ROUND(salary) AS Rounded_Salary FROM Employees;

-- Output: 
-- # FirstName, LastName, salary, Rounded_Salary
-- 'John', 'Doe', '55000.30', '55000'
-- 'Jane', 'Smith', '65000.50', '65001'
-- 'Alice', 'Johnson', '72000.10', '72000'
-- 'Bob', 'Brown', '48000.90', '48001'

/* b. Absolute Values: Show absolute values of salaries */
SELECT FirstName,LastName,salary, ABS(salary) AS Absolute_Salary FROM Employees;

-- Output: 
-- # FirstName, LastName, salary, Absolute_Salary
-- 'John', 'Doe', '55000.30', '55000.30'
-- 'Jane', 'Smith', '65000.50', '65000.50'
-- 'Alice', 'Johnson', '72000.10', '72000.10'
-- 'Bob', 'Brown', '48000.90', '48000.90'

/* c. Ceiling Values: Get ceiling values of order amounts */
SELECT OrderID,TotalAmount,CEIL(TotalAmount) AS Ceiled_Values FROM Orders;
-- Output: 
-- # OrderID, TotalAmount, Ceiled_Values
-- '1', '250.00', '250'
-- '2', '175.50', '176'
-- '3', '300.00', '300'
-- '4', '450.75', '451'
-- '5', '123.40', '124'

-- ------------------------------------------------------------
-- Aggregate Functions Section
-- ------------------------------------------------------------
/* a. Count of Employees: Find total number of employees */
SELECT COUNT(*) AS Total FROM Employees;
-- Output: 
-- # Total
-- '4'

/* b. Sum of Salaries: Calculate total salary expense */
SELECT SUM(Salary) AS Total_Salary FROM Employees;
-- Output: 
-- # Total_Salary
-- '240001.80'

/* c. Average Order Amount: Find average order value */
SELECT AVG(TotalAmount) AS Average_Value FROM Orders;
-- Output: 
-- # Average_Value
-- '259.930000'

/* d. Max/Min Salary: Find highest and lowest salaries */
SELECT MAX(Salary) AS Max_Salary FROM Employees;
SELECT MIN(Salary) AS Min_Salary FROM Employees;
-- Output: 
-- # Max_Salary
-- '72000.10'

-- # Min_Salary
-- '48000.90'

-- ------------------------------------------------------------
-- Character Functions Section
-- ------------------------------------------------------------
/* a. Case Conversion: Show names in uppercase and lowercase */
SELECT FirstName,UPPER( FirstName)AS Upper_Case, LOWER(FirstName)AS Lower_Case FROM Employees;
-- Output: 
-- # FirstName, Upper_Case, Lower_Case
-- 'John', 'JOHN', 'john'
-- 'Jane', 'JANE', 'jane'
-- 'Alice', 'ALICE', 'alice'
-- 'Bob', 'BOB', 'bob'

/* b. Concatenate Names: Create full names */
SELECT FirstName,LastName ,CONCAT(FirstName,' ',LastName) AS FullName FROM Employees;
-- Output: 
-- # FirstName, LastName, FullName
-- 'John', 'Doe', 'John Doe'
-- 'Jane', 'Smith', 'Jane Smith'
-- 'Alice', 'Johnson', 'Alice Johnson'
-- 'Bob', 'Brown', 'Bob Brown'

/* c. Extract Substring: Get first 3 characters of first names */
SELECT FirstName, SUBSTRING(FirstName,1,3) AS FirstThree FROM Employees;
-- Output: 
-- # FirstName, FirstThree
-- 'John', 'Joh'
-- 'Jane', 'Jan'
-- 'Alice', 'Ali'
-- 'Bob', 'Bob'

-- ------------------------------------------------------------
-- Conversion Functions Section
-- ------------------------------------------------------------
/* Convert String to Date: Convert text to DATE type */
SELECT STR_TO_DATE(OrderDate, '%Y-%m-%d') AS Converted FROM Orders;
-- Output: 
-- # Converted
-- '2024-07-15'
-- '2024-08-10'
-- '2024-09-01'
-- '2024-09-10'
-- '2024-08-25'

-- ------------------------------------------------------------
-- Date Functions Section
-- ------------------------------------------------------------
/* a. Current Date/Time: Get current timestamp */
SELECT NOW() AS Current_DateTime;
-- Output: 
-- # Current_DateTime
-- '2025-03-22 16:40:22'

/* b. Extract Year: Get year from order dates */
SELECT OrderDate,YEAR( OrderDate) AS Year FROM Orders;
-- Output: 
-- # OrderDate, Year
-- '2024-07-15', '2024'
-- '2024-08-10', '2024'
-- '2024-09-01', '2024'
-- '2024-09-10', '2024'
-- '2024-08-25', '2024'

/* c. Add Months: Add 3 months to order dates */
SELECT OrderDate,DATE_ADD(OrderDate,INTERVAL 3 MONTH) AS Updated_Date FROM Orders;
-- Output: 
-- # OrderDate, Updated_Date
-- '2024-07-15', '2024-10-15'
-- '2024-08-10', '2024-11-10'
-- '2024-09-01', '2024-12-01'
-- '2024-09-10', '2024-12-10'
-- '2024-08-25', '2024-11-25'

/* d. Days Since Order: Calculate days between order date and now */
SELECT OrderDate, DATEDIFF(NOW(),OrderDate) AS OrderDiff FROM Orders;
-- Output: 
-- # OrderDate, OrderDiff
-- '2024-07-15', '250'
-- '2024-08-10', '224'
-- '2024-09-01', '202'
-- '2024-09-10', '193'
-- '2024-08-25', '209'

-- END of the Task -- 