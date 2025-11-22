show databases;
create database Techsol;
use  Techsol;
-- OUTPUT 11:52:44	use  Techsol	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);
-- OUTPUT 11:52:48	CREATE TABLE Employees (     EmployeeID INT PRIMARY KEY AUTO_INCREMENT,     FirstName VARCHAR(50),     LastName VARCHAR(50),     Salary DECIMAL(10, 2),     BirthDate DATE,     HireDate DATE )	0 row(s) affected	0.031 sec


INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
-- OUTPUT 11:53:03	INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES ('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'), ('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'), ('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'), ('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.032 sec


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
-- OUTPUT 11:53:10	CREATE TABLE Orders (     OrderID INT PRIMARY KEY AUTO_INCREMENT,     OrderDate DATE,     TotalAmount DECIMAL(10, 2),     EmployeeID INT,     FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) )	0 row(s) affected	0.031 sec

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- OUTPUT 11:53:15	INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES ('2024-07-15', 250.00, 1), ('2024-08-10', 175.50, 2), ('2024-09-01', 300.00, 3), ('2024-09-10', 450.75, 1), ('2024-08-25', 123.40, 4)	5 row(s) affected Records: 5  Duplicates: 0  Warnings: 0	0.016 sec

desc table Orders;
-- OUTPUT 11:56:14	desc table Orders	1 row(s) returned	0.047 sec / 0.000 sec

SELECT EmployeeID, FirstName, LastName, ABS(Salary) AS AbsoluteSalary FROM Employees;
-- OUTPUT 11:56:14	SELECT EmployeeID, FirstName, LastName, ABS(Salary) AS AbsoluteSalary FROM Employees LIMIT 0, 50	4 row(s) returned	0.000 sec / 0.000 sec


SELECT OrderID, CEIL(TotalAmount) AS CeilAmount FROM Orders;
-- OUTPUT 11:56:40	SELECT OrderID, CEIL(TotalAmount) AS CeilAmount FROM Orders LIMIT 0, 50	5 row(s) returned	0.016 sec / 0.000 sec

SELECT COUNT(*) AS TotalEmployees FROM Employees;
-- OUTPUT 11:56:45	SELECT COUNT(*) AS TotalEmployees FROM Employees LIMIT 0, 50	1 row(s) returned	0.000 sec / 0.000 sec

SELECT SUM(Salary) AS TotalSalaryExpense FROM Employees;
-- OUTPUT 11:56:53	SELECT SUM(Salary) AS TotalSalaryExpense FROM Employees LIMIT 0, 50	1 row(s) returned	0.000 sec / 0.000 sec

SELECT AVG(TotalAmount) AS AverageOrderAmount FROM Orders;
-- OUTPUT 11:56:59	SELECT AVG(TotalAmount) AS AverageOrderAmount FROM Orders LIMIT 0, 50	1 row(s) returned	0.000 sec / 0.000 sec


SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary FROM Employees;
-- OUTPUT 11:57:05	SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary FROM Employees LIMIT 0, 50	1 row(s) returned	0.000 sec / 0.000 sec
