CREATE DATABASE data_transformer;
USE data_transformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- Customers Data

INSERT INTO Customers VALUES
(1,'Meet','Patel','meet@gmail.com','2022-03-15'),
(2,'Rahul','Sharma','rahul@gmail.com','2021-11-02'),
(3,'Priya','Shah','priya@gmail.com','2023-01-10'),
(4,'Rohan','Mehta','rohan@gmail.com','2024-05-18'),
(5,'Neha','Joshi','neha@gmail.com','2022-06-20'),
(6,'Karan','Desai','karan@gmail.com','2023-08-12'),
(7,'Anjali','Verma','anjali@gmail.com','2024-02-10');

-- Orders Data

INSERT INTO Orders VALUES
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75),
(103,3,'2023-08-10',750.00),
(104,4,'2023-09-12',600.00),
(105,5,'2023-10-15',450.00),
(106,6,'2023-11-20',900.00),
(107,7,'2023-12-05',1200.00);

-- Employees Data

INSERT INTO Employees VALUES
(1,'Meet','Patel','Sales','2020-01-15',50000),
(2,'Rahul','Sharma','HR','2021-03-20',55000),
(3,'Priya','Shah','IT','2019-06-10',65000),
(4,'Rohan','Mehta','Finance','2022-08-05',45000),
(5,'Neha','Joshi','Marketing','2021-05-10',52000),
(6,'Karan','Desai','IT','2020-09-15',60000),
(7,'Anjali','Verma','Sales','2023-02-20',48000);


-- 1. INNER JOIN
SELECT *
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 2. LEFT JOIN
SELECT *
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 3. RIGHT JOIN
SELECT *
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 4. FULL OUTER JOIN
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 5. SUBQUERY
SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);

-- 6. ABOVE AVERAGE SALARY
SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- 7. YEAR AND MONTH
SELECT
    OrderID,
    YEAR(OrderDate),
    MONTH(OrderDate)
FROM Orders;

-- 8. DATE DIFFERENCE
SELECT
    OrderID,
    DATEDIFF(CURDATE(),OrderDate)
FROM Orders;

-- 9. DATE FORMAT
SELECT
    OrderID,
    DATE_FORMAT(OrderDate,'%d-%m-%Y')
FROM Orders;

-- 10. CONCAT
SELECT
    CONCAT(FirstName,' ',LastName) AS FullName
FROM Customers;

-- 11. REPLACE
SELECT
    REPLACE(FirstName,'Meet','Meet')
FROM Customers;

-- 12. UPPER AND LOWER
SELECT
    UPPER(FirstName),
    LOWER(LastName)
FROM Customers;

-- 13. TRIM
SELECT
    TRIM(Email)
FROM Customers;

-- 14. RUNNING TOTAL
SELECT
    OrderID,
    TotalAmount,
    SUM(TotalAmount) OVER (
        ORDER BY OrderDate
    ) AS RunningTotal
FROM Orders;

-- 15. RANK
SELECT
    OrderID,
    TotalAmount,
    RANK() OVER (
        ORDER BY TotalAmount DESC
    ) AS OrderRank
FROM Orders;

-- 16. CASE DISCOUNT
SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;

-- 17. SALARY CATEGORY
SELECT
    EmployeeID,
    Salary,
    CASE
        WHEN Salary >= 60000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;