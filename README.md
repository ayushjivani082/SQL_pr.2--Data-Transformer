# SQL_pr.2--Data-Transformer



repositories link :https://github.com/ayushjivani082/SQL_pr.2--Data-Transformer/tree/77c20eb9ab2ae93a6c64cedf7356dd143fd08859/SQL_2.Data%20Trannsformer


video link:https://drive.google.com/file/d/1ZmrbITjWe9KSRyMHSgpOW5AGucB4kBVe/view?usp=drive_link

# 📊 DATA TRANSFORMER – SQL PROJECT

--Ayush Jivani 

--SQL

**A beginner-friendly MySQL project** using three tables: Customers, Orders and Employees.


---

## 📌 1. Project Overview

Data Transformer is a simple SQL project for practising database creation, table creation, inserting records and writing SQL queries.

The project uses customer details, order details and employee details.

### 🎯 Objectives

- Create a database in MySQL.
- Create three tables.
- Insert seven sample Indian names.
- Connect Customers and Orders using a foreign key.
- Practise joins and subqueries.
- Practise date and string functions.
- Practise window functions and CASE expressions.

### 🧰 Tools

| Tool | Purpose |
|---|---|
| MySQL 8.0+ | Database |
| MySQL Workbench | SQL editor |
| SQL | Query language |

---

## 🗂️ 2. Project Structure

```text
Data-Transformer/
├── data_transformer.sql
└── README.md
```

---

## 🧱 3. Database Tables

This project contains exactly three tables.

### 👥 Customers

| Column | Type | Description |
|---|---|---|
| CustomerID | INT | Primary key |
| FirstName | VARCHAR(50) | First name |
| LastName | VARCHAR(50) | Last name |
| Email | VARCHAR(100) | Email address |
| RegistrationDate | DATE | Registration date |

### 🛒 Orders

| Column | Type | Description |
|---|---|---|
| OrderID | INT | Primary key |
| CustomerID | INT | Foreign key |
| OrderDate | DATE | Order date |
| TotalAmount | DECIMAL(10,2) | Order amount |

### 🧑‍💼 Employees

| Column | Type | Description |
|---|---|---|
| EmployeeID | INT | Primary key |
| FirstName | VARCHAR(50) | First name |
| LastName | VARCHAR(50) | Last name |
| Department | VARCHAR(50) | Department |
| HireDate | DATE | Joining date |
| Salary | DECIMAL(10,2) | Salary |

---

## 🔗 4. Table Relationship

Each order belongs to one customer. The CustomerID field connects the two tables.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS {
        INT CustomerID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email
        DATE RegistrationDate
    }
    ORDERS {
        INT OrderID PK
        INT CustomerID FK
        DATE OrderDate
        DECIMAL TotalAmount
    }
    EMPLOYEES {
        INT EmployeeID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Department
        DATE HireDate
        DECIMAL Salary
    }
```

Employees is a separate table and is not directly linked to the other tables.

---

## 🇮🇳 5. Sample Indian Names

| ID | Name |
|---:|---|
| 1 | Meet Patel |
| 2 | Rahul Sharma |
| 3 | Priya Shah |
| 4 | Rohan Mehta |
| 5 | Neha Joshi |
| 6 | Karan Desai |
| 7 | Anjali Verma |

The same seven names are used in the Customers and Employees sample records.

---

## 📈 6. Order Amount Chart

The chart below represents the seven sample order amounts.

```mermaid
xychart-beta
    title "Order Amounts"
    x-axis [101, 102, 103, 104, 105, 106, 107]
    y-axis "Amount" 0 --> 1300
    bar [150.50, 200.75, 750, 600, 450, 900, 1200]
```

### 💡 Chart observations

- Order 107 has the highest sample amount.
- Order 101 has the lowest sample amount.
- These values come from the sample Orders data.

---

## 🧭 7. SQL Concepts Covered

| No. | SQL concept | Purpose |
|---:|---|---|
| 1 | INNER JOIN | Matching rows |
| 2 | LEFT JOIN | All left rows and matches |
| 3 | RIGHT JOIN | All right rows and matches |
| 4 | FULL OUTER JOIN simulation | Combine join results |
| 5 | Subquery | Query inside a query |
| 6 | Average salary subquery | Compare salary to average |
| 7 | YEAR and MONTH | Extract date parts |
| 8 | DATEDIFF | Date difference |
| 9 | DATE_FORMAT | Format dates |
| 10 | CONCAT | Join text |
| 11 | REPLACE | Replace text |
| 12 | UPPER and LOWER | Change letter case |
| 13 | TRIM | Remove outer spaces |
| 14 | SUM OVER | Running total |
| 15 | RANK | Rank order amounts |
| 16 | CASE | Discount label |
| 17 | CASE | Salary category |

---

## 🔍 8. Query Explanation

### 1️⃣ INNER JOIN
Returns customers that have matching orders.

### 2️⃣ LEFT JOIN
Returns every customer and any matching order.

### 3️⃣ RIGHT JOIN
Returns every order and its matching customer.

### 4️⃣ FULL OUTER JOIN simulation
MySQL has no direct FULL OUTER JOIN syntax. LEFT JOIN and RIGHT JOIN results are combined using UNION.

### 5️⃣ Subquery
Finds customers whose order amount is greater than the average order amount.

### 6️⃣ Above-average salary
Finds employees whose salary is greater than the average salary.

### 7️⃣ YEAR and MONTH
Extracts the year and month from OrderDate.

### 8️⃣ DATEDIFF
Calculates the number of days between OrderDate and the current date.

### 9️⃣ DATE_FORMAT
Displays the order date in day-month-year format.

### 🔟 CONCAT
Combines first name and last name into one value.

### 1️⃣1️⃣ REPLACE
Demonstrates replacing text. In the current SQL script, Meet is replaced with Meet, so the text stays unchanged.

### 1️⃣2️⃣ UPPER and LOWER
Displays names in uppercase and lowercase.

### 1️⃣3️⃣ TRIM
Removes leading and trailing spaces from email values.

### 1️⃣4️⃣ Running total
Uses SUM() OVER() to calculate a cumulative amount.

### 1️⃣5️⃣ RANK
Ranks orders from highest amount to lowest amount.

### 1️⃣6️⃣ Discount CASE
Displays a discount label based on order amount.

### 1️⃣7️⃣ Salary category CASE
Groups employee salaries into High, Medium and Low.

---

## ▶️ 9. How to Run the Project

1. Install MySQL 8.0 or later.
2. Open MySQL Workbench.
3. Open your MySQL connection.
4. Open `data_transformer.sql`.
5. Execute the script.
6. Refresh the SCHEMAS panel.
7. Expand `data_transformer`.
8. Expand Tables to view the three tables.

### ✅ Check table data

```sql
USE data_transformer;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;
```

---

## ⚠️ 10. Important Notes

- Use MySQL 8.0 or later for window functions.
- Create Customers before Orders because Orders references Customers.
- CustomerID values in Orders must exist in Customers.
- CURDATE() uses the current database server date.
- RANK() can assign the same rank to tied values.
- UNION removes duplicate result rows.
- MySQL does not support direct FULL OUTER JOIN syntax.
- The project uses sample data for practice.

### 🔄 Running the script again

If tables already exist, CREATE TABLE can return an error. To recreate the sample tables, run these statements first:

```sql
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;
```

⚠️ Dropping tables deletes their existing data. Only do this when you are okay with recreating the sample records.

---

## 🎓 11. Learning Outcomes

After completing this project, a learner can:

- Create and select a database.
- Create tables with primary and foreign keys.
- Insert and retrieve records.
- Join related tables.
- Write nested queries.
- Apply date and string functions.
- Use aggregate and window functions.
- Apply conditional logic with CASE.
- Read query output and check errors.

---

## 🏁 12. Conclusion

Data Transformer is a basic SQL practice project based on customer, order and employee information. It demonstrates common MySQL operations and query concepts using a small sample dataset.

**Project status:** Ready for practice and learning. ✅

