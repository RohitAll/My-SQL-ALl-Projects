-- Question: Write SQL queries in MySQL to perform the following tasks:

-- 1. Create a new database named company_sales_db.
-- 2. Create a Customers table.
-- 3. Create an Employees table.
-- 4. Create a Products table.
-- 5. Create a Sales table.
-- 6. Use appropriate data types in every table.
-- 7. Apply a Primary Key to every table and Foreign Keys in the Sales table.
-- 8. Check the database using the SHOW DATABASES; command.
-- 9. Check all the tables using the SHOW TABLES; command.
-- 10. Create a Temporary Table and delete it using the DROP command


DROP DATABASE IF EXISTS company_sales_db;

CREATE DATABASE company_sales_db;
USE company_sales_db;


-- 1. CUSTOMERS
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);

-- 2. EMPLOYEES
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

-- 3. PRODUCTS
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2),
    stock_quantity INT
);

-- 4. SALES
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    product_id INT,
    sale_date DATE,
    city VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount_percent DECIMAL(5,2),
    payment_method VARCHAR(30),
    sale_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- SHOW DATABASES;
-- SHOW TABLES;

-- 1. Data
CREATE TABLE Data (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    class VARCHAR(50)
);
-- DROP TABLE Data;

-- 1. Insert all 15 records into the Customers table.
-- 2. Insert all 10 records into the Employees table.
-- 3. Insert all 10 records into the Products table.
-- 4. Insert all 30 records into the Sales table.
-- 5. Insert one new record into the Customers table.
-- 6. Insert one new record into the Employees table.
-- 7. Insert one new record into the Products table.
-- 8. Insert one new sales transaction into the Sales table.
-- CUSTOMERS: 15 records
INSERT INTO Customers
    (customer_id, customer_name, city, state, signup_date)
VALUES
	(1,'Aarav Sharma','Patna','Bihar','2025-01-10'),
    (2,'Priya Verma','Delhi','Delhi','2025-01-15'),
    (3,'Rahul Singh','Mumbai','Maharashtra','2025-02-02'),
    (4,'Sneha Gupta','Patna','Bihar','2025-02-18'),
    (5,'Amit Kumar','Kolkata','West Bengal','2025-03-05'),
    (6,'Neha Das','Delhi','Delhi','2025-03-12'),
    (7,'Vikram Yadav','Lucknow','Uttar Pradesh','2025-03-20'),
    (8,'Pooja Mishra','Mumbai','Maharashtra','2025-04-01'),
    (9,'Rohit Jain','Jaipur','Rajasthan','2025-04-11'),
    (10,'Ananya Roy','Kolkata','West Bengal','2025-04-25'),
    (11,'Karan Mehta','Delhi','Delhi','2025-05-03'),
    (12,'Simran Kaur','Chandigarh','Chandigarh','2025-05-17'),
	(13,'Deepak Patel','Ahmedabad','Gujarat','2025-06-01'),
    (14,'Isha Sinha','Patna','Bihar','2025-06-14'),
    (15,'Manish Thakur','Lucknow','Uttar Pradesh','2025-06-28');
  
-- EMPLOYEES: 10 records
INSERT INTO Employees
    (employee_id, employee_name, department, city, salary, joining_date)
VALUES
    (101,'Rakesh Kumar','Sales','Patna',28000,'2023-02-10'),
    (102,'Priyanka Singh','Sales','Delhi',32000,'2022-08-15'),
    (103,'Aman Gupta','Sales','Mumbai',30000,'2023-05-20'),
    (104,'Kavita Sharma','Marketing','Kolkata',35000,'2021-11-01'),
	(105,'Saurabh Verma','Sales','Patna',27000,'2024-01-12'),
    (106,'Nisha Roy','Sales','Delhi',33000,'2022-04-18'),
	(107,'Mohit Jain','Support','Jaipur',26000,'2023-09-05'),
    (108,'Pankaj Das','Sales','Kolkata',29000,'2024-03-22'),
    (109,'Ritu Patel','Sales','Ahmedabad',31000,'2022-12-10'),
    (110,'Vivek Mishra','Support','Lucknow',25000,'2024-06-01');
    
-- PRODUCTS: 10 records
INSERT INTO Products
    (product_id, product_name, category, unit_price , stock_quantity)
VALUES
	(201,'Laptop','Electronics',55000,25),
    (202,'Smartphone','Electronics',22000,50),
    (203,'Headphones','Accessories',1500,100),
    (204,'Keyboard','Accessories',900,80),
    (205,'Office Chair','Furniture',6500,20),
	(206,'Desk','Furniture',8500,15),
    (207,'Monitor','Electronics',12000,30),
    (208,'Mouse','Accessories',600,120),
    (209,'Printer','Electronics',14500,12),
    (210,'Webcam','Accessories',2500,40);
    
    
-- SALES: 30 records
INSERT INTO Sales
    (sale_id , customer_id, employee_id, product_id, sale_date, city,quantity, unit_price, discount_percent,  payment_method, sale_status)
VALUES
    (1001,1,101,201,'2025-07-01','Patna',1,55000,5,'UPI','Completed'),
    (1002,2,102,202,'2025-07-02','Delhi',2,22000,10,'Card','Completed'),
    (1003,3,103,203,'2025-07-03','Mumbai',5,1500,0,'UPI','Completed'),
    (1004,4,105,205,'2025-07-04','Patna',2,6500,5,'Cash','Completed'),
    (1005,5,108,207,'2025-07-05','Kolkata',1,12000,0,'Card','Completed'),
    (1006,6,106,201,'2025-07-06','Delhi',1,55000,8,'UPI','Completed'),
    (1007,7,102,204,'2025-07-07','Lucknow',10,900,0,'Cash','Completed'),
    (1008,8,103,206,'2025-07-08','Mumbai',1,8500,5,'Card','Pending'),
    (1009,9,107,208,'2025-07-09','Jaipur',8,600,0,'UPI','Completed'),
    (1010,10,108,209,'2025-07-10','Kolkata',1,14500,10,'Card','Completed'),
    (1011,11,106,202,'2025-07-11','Delhi',3,22000,5,'UPI','Completed'),
    (1012,12,109,210,'2025-07-12','Chandigarh',4,2500,0,'Cash','Completed'),
    (1013,13,109,207,'2025-07-13','Ahmedabad',2,12000,5,'Card','Completed'),
    (1014,14,101,203,'2025-07-14','Patna',10,1500,0,'UPI','Completed'),
    (1015,15,110,205,'2025-07-15','Lucknow',1,6500,0,'Cash','Cancelled'),
    (1016,1,105,202,'2025-07-16','Patna',1,22000,5,'UPI','Completed'),
    (1017,2,102,209,'2025-07-17','Delhi',2,14500,10,'Card','Completed'),
    (1018,3,103,201,'2025-07-18','Mumbai',1,55000,0,'UPI','Completed'),
    (1019,4,101,208,'2025-07-19','Patna',15,600,0,'Cash','Completed'),
    (1020,5,108,206,'2025-07-20','Kolkata',2,8500,5,'Card','Completed'),
    (1021,6,106,207,'2025-07-21','Delhi',2,12000,0,'UPI','Pending'),
    (1022,7,105,210,'2025-07-22','Lucknow',3,2500,5,'Cash','Completed'),
    (1023,8,103,202,'2025-07-23','Mumbai',2,22000,10,'Card','Completed'),
    (1024,9,107,204,'2025-07-24','Jaipur',5,900,0,'UPI','Completed'),
    (1025,10,104,201,'2025-07-25','Kolkata',1,55000,5,'Card','Completed'),
    (1026,11,102,205,'2025-07-26','Delhi',2,6500,0,'UPI','Completed'),
    (1027,12,109,203,'2025-07-27','Chandigarh',6,1500,0,'Cash','Completed'),
    (1028,13,109,209,'2025-07-28','Ahmedabad',1,14500,5,'Card','Completed'),
    (1029,14,101,202,'2025-07-29','Patna',2,22000,10,'UPI','Completed'),
    (1030,15,110,208,'2025-07-30','Lucknow',10,600,0,'Cash','Completed');
    
-- CUSTOMERS: 1 new records
INSERT INTO Customers
    (customer_id, customer_name, city, state, signup_date)
VALUES
	(16,'kp Sharma','Siwan','Bihar','2024-02-12');

-- EMPLOYEES: 1 new records
INSERT INTO Employees
    (employee_id, employee_name, department, city, salary, joining_date)
VALUES
    (111,'Kp Sharma','Sales','Siwan',29000,'2024-02-10');

-- PRODUCTS: 1 new records
INSERT INTO Products
    (product_id, product_name, category, unit_price , stock_quantity)
VALUES
	(211,'mobile','Electronics',565000,20);
    

-- SALES: 1 new transaction records
INSERT INTO Sales
    (sale_id , customer_id, employee_id, product_id, sale_date, city,quantity, unit_price, discount_percent,  payment_method, sale_status)
VALUES
    (1035,16,111,211,'2024-07-01','Siwan',1,65000,8,'UPI','Completed');
    
    
-- 1. Extract the data of all Customers.
-- 2. Extract the data of all Employees.
-- 3. Extract the data of all Products.
-- 4. Extract Completed Sales.
-- 5. Show only Customer Name and City.
-- 6. Extract all Customers from Delhi.
-- 7. Extract all Sales Records from Patna.
-- 8. Extract Products with a Unit Price greater than ₹20,000.
-- 9. Extract Employees with a Salary greater than ₹10,000.
-- 10. Extract only Sales ID, Date, and Quantity.
    
    
SELECT * FROM Customers;
SELECT * FROM Employees;
SELECT * FROM Products;

SELECT * FROM Sales 
WHERE Status = 'Completed';

SELECT customer_name, city FROM Customers;

SELECT * FROM Customers
WHERE city = "Delhi";

SELECT * FROM Sales
WHERE city = "Patna";

SELECT * FROM Sales
WHERE unit_price > 20000;

SELECT * FROM Employees
WHERE salary > 10000;

SELECT sale_id, sale_date, quantity FROM Sales;



-- • Update a Customer's City.
-- • Update an Employee's Salary.
-- • Update a Product's Price.
-- • Update a Product's Stock.
-- • Change the Status of Pending Sales to Completed.
-- • Delete an incorrect Customer Record.
-- • Delete a Cancelled Sales Record.
-- • Verify Data after Updating.
-- • Verify Data after Deleting.

UPDATE Customers 
SET City = 'Siwan' 
WHERE customer_id = 1;

UPDATE Employees
SET Salary = 500000 
WHERE employee_id = 101;

UPDATE Products
SET unit_price = 50000
WHERE product_id = 203;

UPDATE Products
SET stock_quantity = 20
WHERE product_id = 209;

UPDATE Sales
SET sale_status = "Completed"
WHERE sale_id = 1008 AND sale_status = "Pending";

DELETE FROM Sales
WHERE customer_id = 16;

DELETE FROM Sales
WHERE customer_id = 15 AND sale_status = "Cancelled";

SELECT * FROM Customers WHERE Customer_id= 1;
SELECT * FROM Employees WHERE Employee_id = 101;
SELECT * FROM Products WHERE Product_id = 203;
SELECT * FROM Products WHERE Product_id = 209;
SELECT * FROM Sales WHERE Sale_id = 1008;

SELECT * FROM Customers WHERE Customer_id = 16;
SELECT * FROM Sales WHERE Customer_id = 15;



-- 1. Retrieve Completed Sales that occurred in Delhi.
-- 2. Retrieve Customers from Patna or Delhi.
-- 3. Retrieve all Sales except Cancelled ones.
-- 4. Retrieve Products with a Price between ₹5,000 and ₹20,000.
-- 5. Retrieve Sales from Delhi, Patna, and Mumbai.
-- 6. Retrieve Customers whose names start with 'A'.
-- 7. Retrieve Products whose names contain 'phone'.
-- 8. Retrieve Sales from cities other than Delhi and Patna.


SELECT * FROM Sales
WHERE city = "Delhi" AND sale_status = "Completed";

SELECT * FROM Customers
WHERE city = "Patna" OR city = "Delhi";

SELECT * FROM Sales
WHERE sale_status != "Cancelled";

SELECT * FROM Products
WHERE unit_price BETWEEN 5000 AND 20000;

SELECT * FROM Sales
WHERE city IN("Delhi", "Patna", "Mumbai");

SELECT * FROM Customers
WHERE customer_name LIKE "A%";

SELECT * FROM Products
WHERE product_name LIKE "%Phone%";

SELECT * FROM Sales
WHERE city NOT IN("Delhi", "Patna");


-- 1. Sort all Sales by Date in Ascending order.
-- 2. Sort all Sales by Date in Descending order.
-- 3. Retrieve the top 5 most expensive Products.
-- 4. Retrieve the 5 cheapest Products.
-- 5. Retrieve the top 3 highest-paid Employees (highest Salary).
-- 6. Retrieve the 3 lowest-paid Employees (lowest Salary).
-- 7. Retrieve the latest 5 Sales Records.
-- 8. Retrieve the top 5 Sales Amounts.
-- 9. Retrieve the 2nd and 3rd Sales Records using LIMIT and OFFSET.


SELECT * FROM Sales
ORDER BY sale_date ASC;

SELECT * FROM Sales
ORDER BY sale_date DESC;

SELECT * FROM Products
ORDER BY unit_price DESC
LIMIT 5;

SELECT * FROM Products
ORDER BY unit_price ASC
LIMIT 5;

SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;

SELECT * FROM employees
ORDER BY salary ASC
LIMIT 3;

SELECT * FROM Sales
ORDER BY sale_date DESC
LIMIT 5;

SELECT * FROM Sales
ORDER BY unit_price DESC
LIMIT 5;

SELECT * FROM Sales
LIMIT 2
OFFSET 1;

-- 1. Find the total number of Customers.
-- 2. Find the total number of Employees.
-- 3. Find the total number of Products.
-- 4. Find the total number of Sales Transactions.
-- 5. Find the Total Quantity of all Sales.
-- 6. Find the Total Revenue of all Sales.
-- 7. Find the Average Sales Value.
-- 8. Find the Product with the highest Price.
-- 9. Find the Product with the lowest Price.
-- 10. Find the Maximum and Minimum Employee Salary.

SELECT COUNT(*) AS 'total_customers' FROM customers;

SELECT COUNT(*) AS 'total_employees' FROM employees;

SELECT count(*) AS 'total_product' FROM products;

SELECT count(*) AS 'total_sales_Transactions' FROM Sales;

SELECT SUM(quantity) AS 'total_quantity' FROM Sales;

SELECT SUM(quantity * unit_price * (1 - discount_percent/100)) AS 'total_Revenue' FROM Sales;

SELECT AVG(unit_price) AS 'average_sales' FROM Sales;

SELECT MAX(unit_price) AS 'highest_price' FROM products;

SELECT MIN(unit_price) AS 'lowest_price' FROM products;

SELECT 
    MAX(salary) AS 'maximum_salary', 
    MIN(salary) AS 'minimum_salary' 
FROM employees;



-- 1. Find City-wise Total Sales.
-- 2. Find Employee-wise Total Sales.
-- 3. Find Product-wise Total Sales.
-- 4. Find Transaction Count by Payment Method.
-- 5. Find Record Count by Sale Status.
-- 6. Find City-wise Average Sales.
-- 7. Find Employee-wise Total Revenue.
-- 8. Find Employees whose Total Sales are greater than ₹10,000.
-- 9. Find Cities where Total Revenue is greater than ₹50,000.
-- 10. Find Products whose Total Quantity Sold is greater than 5.
-- 11. Find Payment Methods with more than 3 Transactions.



SELECT 
	city,
	SUM(quantity * unit_price) AS "City-wise_Total_Sales"
FROM Sales
GROUP BY city;

SELECT 
    employee_id, 
    SUM(quantity * unit_price) AS "employees_wise_Total_Sales"   
FROM sales
GROUP BY employee_id;

SELECT 
    product_id, 
    SUM(quantity * unit_price) AS "employees_wise_Total_Sales" 
FROM sales
GROUP BY product_id;

SELECT
    payment_method,
    COUNT(*) AS "Transactions_Count"
FROM sales
GROUP BY payment_method;

SELECT
    sale_status,
    COUNT(*) AS "Records_Count"
FROM sales
GROUP BY sale_status;

SELECT 
    city, 
    AVG(quantity * unit_price) AS "City_wise_Average_Sales"  
FROM sales
GROUP BY city;

SELECT
    employee_id,
    SUM(quantity * unit_price * (1 - discount_percent/100)) AS "Employee_wise_Total_Revenue"
FROM sales
WHERE sale_status = "completed"
GROUP BY employee_id;

SELECT
    employee_id,
    SUM(quantity * unit_price) AS "Total_Revenue"
FROM sales
GROUP BY employee_id
HAVING SUM(quantity * unit_price) > 1000;


SELECT 
	city,
	SUM(quantity * unit_price * (1 - discount_percent / 100.0)) AS "total_revenue"
FROM Sales
WHERE sale_status = 'Completed'
GROUP BY city
HAVING SUM(quantity * unit_price * (1 - discount_percent / 100.0)) > 50000;


SELECT 
     product_id,
	 SUM(quantity) AS "total_quantity_sold"
FROM Sales
GROUP BY product_id
HAVING SUM(quantity) > 5;


SELECT 
    payment_method,
	COUNT(*) AS "transaction_count"
FROM Sales
GROUP BY payment_method
HAVING COUNT(*) > 3;


SELECT 
	employee_id,
	SUM(quantity * unit_price * (1 - discount_percent / 100.0)) AS "total_revenue"
FROM Sales
WHERE sale_status = 'Completed'
GROUP BY employee_id
ORDER BY total_revenue DESC
LIMIT 1;



