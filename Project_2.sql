CREATE DATABASE DataTransformer;

USE Datatransformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'Ram', 'Varma', 'ram.12@gmail.com', '2023-06-15'),
(2, 'Rahul;', 'Sharma', 'rahuls@gmail.com', '2023-06-20'),
(3, 'Rohan', 'Shah', 'rohan.shah@gmail.com', '2023-07-01'),
(4, 'Sita', 'Singh', 'sita22@gmail.com', '2023-07-10'),
(5, 'Gita', 'Bhatt', 'gitabhatt@gmail.com', '2023-08-05');

SELECT * FROM Customers;

UPDATE Customers SET FirstName= 'John' WHERE CustomerID = 2; 

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2023-07-10', 750.00),
(104, 4, '2023-08-15', 1200.00),
(105, 2, '2023-09-05', 450.00);

SELECT * FROM Orders;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Arav', 'Patel', 'Sales', '2022-01-15', 60000),
(2, 'Priya', 'Sharma', 'HR', '2021-05-20', 45000),
(3, 'Dhruv', 'Josi', 'IT', '2020-03-10', 85000),
(4, 'Krish', 'Desai', 'Finance', '2023-02-01', 35000),
(5, 'Khushi', 'Trivedi', 'Sales', '2022-08-12', 75000);

SELECT * FROM Employees;

SELECT c.CustomerID,c.FirstName,c.LastName,o.OrderID,o.OrderDate, o.TotalAmount   
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID,c.FirstName,c.LastName,o.OrderID,o.OrderDate, o.TotalAmount   
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID,c.FirstName,c.LastName,o.OrderID,o.OrderDate, o.TotalAmount   
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID,c.FirstName,c.LastName,o.OrderID,o.OrderDate,o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID

UNION ALL

SELECT c.CustomerID,c.FirstName,c.LastName,o.OrderID,o.OrderDate,o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;

SELECT CustomerID,FirstName,LastName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);

SELECT EmployeeID, FirstName, LastName
FROM employees
WHERE salary >(SELECT AVG(salary) FROM EMployees);

SELECT OrderID, OrderDate,
 YEAR(OrderDate), MONTH(OrderDAte) FROM Orders;

SELECT OrderID,OrderDate,
CURDATE() AS CurrentDate,
DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

SELECT OrderID,OrderDate,
DATE_FORMAT(OrderDate, '%d-%m-%Y') AS FormattedDate
FROM Orders;

SELECT CustomerID,
CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

SELECT CustomerID, FirstName,
REPLACE(FirstName, 'John', 'Jonathan') 
FROM Customers;

SELECT CustomerID,
UPPER(FirstName) AS UpperFirstName,
LOWER(LastName) AS LowerLastName
FROM Customers;

SELECT CustomerID,
TRIM(Email) AS TrimmedEmail
FROM Customers;

SELECT OrderID, CustomerID, OrderDate, TotalAmount,
SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID ) AS RunningTotal 
FROM Orders;

SELECT OrderID,CustomerID, TotalAmount,
RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

SELECT OrderID,TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN 10
        WHEN TotalAmount > 500 THEN 5
        ELSE 0
    END AS DiscountPercentage
FROM Orders;

SELECT  EmployeeID, FirstName, LastName, Department, Salary,   
    CASE
        WHEN Salary > 70000 THEN 'High'
        WHEN Salary >= 40000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;