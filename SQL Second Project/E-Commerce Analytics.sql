DROP DATABASE IF EXISTS shopsphere_ecommerce_db;
CREATE DATABASE shopsphere_ecommerce_db;
USE shopsphere_ecommerce_db;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY, 
    customer_name VARCHAR(100) NOT NULL, 
    city VARCHAR(50), state VARCHAR(50), 
    signup_date DATE, 
    customer_segment VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY, 
    employee_name VARCHAR(100) NOT NULL, 
    department VARCHAR(40), city VARCHAR(50), 
    monthly_salary DECIMAL(10,2), 
    joining_date DATE
);

CREATE TABLE Products (
	product_id INT PRIMARY KEY, 
    product_name VARCHAR(100) NOT NULL, 
    category VARCHAR(50), brand VARCHAR(50), 
    unit_price DECIMAL(10,2), 
    stock_quantity INT, 
    reorder_level INT
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY, 
    customer_id INT NOT NULL, 
    employee_id INT NOT NULL, 
    order_date DATE, 
    city VARCHAR(50), 
    order_status VARCHAR(30), 
    order_channel VARCHAR(30), 
    order_total DECIMAL(12,2), 
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id), 
    FOREIGN KEY(employee_id) REFERENCES Employees(employee_id)
);
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY, 
    order_id INT NOT NULL,
    product_id INT NOT NULL, 
    quantity INT, 
    unit_price DECIMAL(10,2), 
    discount_percent DECIMAL(5,2), 
    FOREIGN KEY(order_id) REFERENCES Orders(order_id), 
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY, 
    order_id INT NOT NULL, 
    payment_date DATE, 
    payment_method VARCHAR(30), 
    payment_status VARCHAR(30), 
    amount DECIMAL(12,2), 
    FOREIGN KEY(order_id) REFERENCES Orders(order_id)
);
CREATE TABLE Returns (
	return_id INT PRIMARY KEY, 
    order_id INT NOT NULL, 
    product_id INT NOT NULL, 
    return_date DATE, 
    return_reason VARCHAR(60), 
    return_status VARCHAR(30), 
    refund_amount DECIMAL(10,2), 
    FOREIGN KEY(order_id) REFERENCES Orders(order_id)
);


-- CUSTOMERS: 30 records
INSERT INTO Customers VALUES

(1,'Customer 01','Delhi','Delhi','2024-01-13','New'),
(2,'Customer 02','Kolkata','West Bengal','2024-04-24','Premium'),
(3,'Customer 03','Delhi','Delhi','2024-12-12','Regular'),
(4,'Customer 04','Hyderabad','Telangana','2024-08-04','Regular'),
(5,'Customer 05','Patna','Bihar','2024-02-17','Premium'),
(6,'Customer 06','Kolkata','West Bengal','2024-09-15','Regular'),
(7,'Customer 07','Bengaluru','Karnataka','2024-04-11','Corporate'),
(8,'Customer 08','Kolkata','West Bengal','2024-08-17','New'),
(9,'Customer 09','Patna','Bihar','2025-01-23','Premium'),
(10,'Customer 10','Pune','Maharashtra','2024-06-23','New'),
(11,'Customer 11','Mumbai','Maharashtra','2024-04-20','New'),
(12,'Customer 12','Delhi','Delhi','2024-02-17','Corporate'),
(13,'Customer 13','Delhi','Delhi','2024-07-02','New'),
(14,'Customer 14','Hyderabad','Telangana','2024-05-15','Regular'),
(15,'Customer 15','Ahmedabad','Gujarat','2024-10-01','Regular'),
(16,'Customer 16','Pune','Maharashtra','2024-02-10','New'),
(17,'Customer 17','Hyderabad','Telangana','2025-03-29','New'),
(18,'Customer 18','Hyderabad','Telangana','2024-04-08','Regular'),
(19,'Customer 19','Patna','Bihar','2024-12-04','Premium'),
(20,'Customer 20','Lucknow','Uttar Pradesh','2024-02-10','Premium'),
(21,'Customer 21','Delhi','Delhi','2024-07-13','New'),
(22,'Customer 22','Ahmedabad','Gujarat','2024-11-21','New'),
(23,'Customer 23','Mumbai','Maharashtra','2024-07-08','New'),
(24,'Customer 24','Kolkata','West Bengal','2024-12-09','New'),
(25,'Customer 25','Delhi','Delhi','2024-11-07','Premium'),
(26,'Customer 26','Bengaluru','Karnataka','2025-01-08','Premium'),
(27,'Customer 27','Mumbai','Maharashtra','2024-08-24','Corporate'),
(28,'Customer 28','Lucknow','Uttar Pradesh','2025-04-18','Premium'),
(29,'Customer 29','Jaipur','Rajasthan','2025-03-07','Regular'),
(30,'Customer 30','Kolkata','West Bengal','2025-02-24','Regular');

-- EMPLOYEES: 12 records
INSERT INTO Employees VALUES

(101,'Aarav Sharma','Customer Support','Jaipur',32000,'2021-05-16'),
(102,'Priya Verma','Operations','Kolkata',46000,'2022-10-07'),
(103,'Rahul Singh','Operations','Kolkata',39000,'2023-03-22'),
(104,'Sneha Gupta','Sales','Ahmedabad',32000,'2021-10-13'),
(105,'Amit Kumar','Operations','Kolkata',41000,'2024-01-09'),
(106,'Neha Das','Operations','Lucknow',42000,'2023-05-28'),
(107,'Vikram Yadav','Customer Support','Hyderabad',35000,'2022-03-26'),
(108,'Pooja Mishra','Operations','Mumbai',39000,'2021-07-06'),
(109,'Rohit Jain','Sales','Patna',28000,'2024-07-09'),
(110,'Ananya Roy','Operations','Mumbai',37000,'2024-05-06'),
(111,'Karan Mehta','Customer Support','Delhi',36000,'2024-05-05'),
(112,'Simran Kaur','Operations','Ahmedabad',32000,'2024-02-08');

-- PRODUCTS: 20 records
INSERT INTO Products VALUES

(201,'Laptop','Electronics','TechPro',55000,3,5),
(202,'Smartphone','Electronics','Nova',24000,89,15),
(203,'Headphones','Accessories','SoundMax',1800,100,15),
(204,'Keyboard','Accessories','KeyWorks',1200,16,15),
(205,'Office Chair','Furniture','ComfortCo',7200,57,10),
(206,'Desk','Furniture','WoodCraft',9500,60,5),
(207,'Monitor','Electronics','ViewPlus',14500,94,15),
(208,'Mouse','Accessories','ClickIt',650,66,10),
(209,'Printer','Electronics','PrintPro',16000,66,5),
(210,'Webcam','Accessories','ClearView',2800,82,15),
(211,'Tablet','Electronics','Nova',18000,83,10),
(212,'Power Bank','Accessories','Volt',1500,21,15),
(213,'Bookshelf','Furniture','WoodCraft',5800,99,10),
(214,'Smart Watch','Electronics','Pulse',6500,71,5),
(215,'USB Drive','Accessories','DataGo',700,78,15),
(216,'Router','Electronics','NetWave',3200,64,5),
(217,'Study Lamp','Home','BrightHome',1100,16,15),
(218,'Water Bottle','Home','Aqua',500,41,10),
(219,'Air Cooler','Home Appliances','Breeze',12500,9,10),
(220,'Gaming Chair','Furniture','ComfortCo',11500,74,5);

-- ORDERS: 100 records
INSERT INTO Orders VALUES

(1,3,112,'2025-05-05','Lucknow','Cancelled','Mobile App',0.00),
(2,5,111,'2025-05-02','Hyderabad','Delivered','Phone',0.00),
(3,7,109,'2025-06-26','Jaipur','Shipped','Phone',0.00),
(4,22,111,'2025-04-06','Ahmedabad','Processing','Phone',0.00),
(5,4,104,'2025-02-27','Bengaluru','Delivered','Mobile App',0.00),
(6,19,104,'2025-01-02','Bengaluru','Shipped','Website',0.00),
(7,8,102,'2025-01-09','Jaipur','Delivered','Mobile App',0.00),
(8,9,111,'2025-05-05','Pune','Delivered','Phone',0.00),
(9,8,108,'2025-04-15','Bengaluru','Delivered','Phone',0.00),
(10,12,107,'2025-04-16','Jaipur','Processing','Website',0.00),
(11,22,111,'2025-06-15','Jaipur','Delivered','Marketplace',0.00),
(12,26,102,'2025-03-05','Ahmedabad','Delivered','Phone',0.00),
(13,5,107,'2025-02-16','Lucknow','Delivered','Website',0.00),
(14,15,109,'2025-01-26','Lucknow','Shipped','Website',0.00),
(15,3,104,'2025-02-12','Lucknow','Delivered','Mobile App',0.00),
(16,28,107,'2025-01-16','Kolkata','Delivered','Phone',0.00),
(17,9,108,'2025-03-15','Delhi','Shipped','Phone',0.00),
(18,5,104,'2025-03-17','Kolkata','Cancelled','Website',0.00),
(19,24,106,'2025-01-15','Jaipur','Delivered','Mobile App',0.00),
(20,2,109,'2025-01-21','Delhi','Delivered','Website',0.00),
(21,22,104,'2025-04-14','Bengaluru','Cancelled','Mobile App',0.00),
(22,19,110,'2025-01-11','Mumbai','Delivered','Marketplace',0.00),
(23,30,105,'2025-02-22','Kolkata','Delivered','Phone',0.00),
(24,5,111,'2025-06-15','Kolkata','Delivered','Website',0.00),
(25,1,108,'2025-06-09','Ahmedabad','Cancelled','Website',0.00),
(26,18,104,'2025-05-10','Lucknow','Delivered','Marketplace',0.00),
(27,29,102,'2025-03-04','Hyderabad','Delivered','Phone',0.00),
(28,27,109,'2025-03-19','Bengaluru','Cancelled','Website',0.00),
(29,22,109,'2025-03-18','Hyderabad','Cancelled','Mobile App',0.00),
(30,9,102,'2025-01-28','Lucknow','Delivered','Marketplace',0.00),
(31,20,104,'2025-03-29','Delhi','Shipped','Marketplace',0.00),
(32,17,108,'2025-03-06','Kolkata','Delivered','Phone',0.00),
(33,27,105,'2025-01-12','Lucknow','Delivered','Mobile App',0.00),
(34,21,105,'2025-02-11','Kolkata','Delivered','Phone',0.00),
(35,18,101,'2025-01-29','Jaipur','Cancelled','Mobile App',0.00),
(36,18,101,'2025-04-05','Mumbai','Delivered','Phone',0.00),
(37,5,101,'2025-03-20','Lucknow','Processing','Website',0.00),
(38,29,106,'2025-02-23','Patna','Shipped','Marketplace',0.00),
(39,25,109,'2025-04-15','Bengaluru','Shipped','Mobile App',0.00),
(40,28,103,'2025-02-15','Mumbai','Delivered','Marketplace',0.00),
(41,26,107,'2025-06-21','Lucknow','Delivered','Website',0.00),
(42,13,101,'2025-05-01','Patna','Delivered','Phone',0.00),
(43,12,105,'2025-02-28','Patna','Delivered','Mobile App',0.00),
(44,13,106,'2025-03-13','Bengaluru','Cancelled','Marketplace',0.00),
(45,12,111,'2025-05-11','Lucknow','Shipped','Marketplace',0.00),
(46,1,102,'2025-03-08','Mumbai','Delivered','Marketplace',0.00),
(47,2,102,'2025-06-02','Ahmedabad','Delivered','Marketplace',0.00),
(48,14,110,'2025-05-11','Delhi','Delivered','Mobile App',0.00),
(49,9,101,'2025-04-22','Patna','Delivered','Mobile App',0.00),
(50,12,107,'2025-01-18','Hyderabad','Shipped','Website',0.00),
(51,24,105,'2025-05-10','Lucknow','Shipped','Marketplace',0.00),
(52,13,112,'2025-03-17','Ahmedabad','Delivered','Phone',0.00),
(53,22,107,'2025-06-23','Ahmedabad','Delivered','Marketplace',0.00),
(54,13,109,'2025-01-01','Ahmedabad','Delivered','Phone',0.00),
(55,26,110,'2025-06-05','Jaipur','Delivered','Phone',0.00),
(56,22,104,'2025-05-11','Mumbai','Processing','Mobile App',0.00),
(57,22,102,'2025-03-14','Patna','Shipped','Marketplace',0.00),
(58,3,104,'2025-06-22','Lucknow','Delivered','Mobile App',0.00),
(59,5,101,'2025-01-12','Ahmedabad','Cancelled','Website',0.00),
(60,15,107,'2025-06-11','Delhi','Delivered','Phone',0.00),
(61,16,107,'2025-03-04','Delhi','Shipped','Website',0.00),
(62,29,102,'2025-04-19','Pune','Delivered','Phone',0.00),
(63,2,109,'2025-03-05','Ahmedabad','Delivered','Phone',0.00),
(64,22,109,'2025-05-24','Delhi','Delivered','Phone',0.00),
(65,20,112,'2025-05-10','Hyderabad','Processing','Phone',0.00),
(66,29,103,'2025-05-02','Patna','Delivered','Mobile App',0.00),
(67,27,111,'2025-03-12','Mumbai','Delivered','Mobile App',0.00),
(68,9,108,'2025-01-20','Mumbai','Delivered','Marketplace',0.00),
(69,11,109,'2025-01-21','Hyderabad','Delivered','Phone',0.00),
(70,23,103,'2025-02-24','Lucknow','Delivered','Marketplace',0.00),
(71,18,108,'2025-04-17','Delhi','Delivered','Phone',0.00),
(72,13,110,'2025-06-28','Kolkata','Processing','Phone',0.00),
(73,16,101,'2025-04-01','Delhi','Shipped','Phone',0.00),
(74,18,112,'2025-05-20','Bengaluru','Processing','Phone',0.00),
(75,8,105,'2025-04-22','Pune','Delivered','Marketplace',0.00),
(76,22,111,'2025-04-14','Hyderabad','Processing','Mobile App',0.00),
(77,20,109,'2025-01-07','Hyderabad','Delivered','Website',0.00),
(78,3,111,'2025-04-20','Hyderabad','Processing','Mobile App',0.00),
(79,2,105,'2025-04-08','Kolkata','Delivered','Marketplace',0.00),
(80,11,107,'2025-03-13','Bengaluru','Delivered','Website',0.00),
(81,16,101,'2025-05-19','Pune','Cancelled','Marketplace',0.00),
(82,8,111,'2025-01-18','Ahmedabad','Shipped','Mobile App',0.00),
(83,7,101,'2025-06-09','Ahmedabad','Delivered','Phone',0.00),
(84,22,102,'2025-05-25','Lucknow','Delivered','Marketplace',0.00),
(85,25,106,'2025-02-12','Hyderabad','Delivered','Website',0.00),
(86,25,103,'2025-03-21','Pune','Delivered','Marketplace',0.00),
(87,19,111,'2025-04-07','Lucknow','Cancelled','Mobile App',0.00),
(88,3,110,'2025-06-26','Hyderabad','Delivered','Marketplace',0.00),
(89,28,111,'2025-06-03','Hyderabad','Processing','Website',0.00),
(90,12,109,'2025-04-20','Patna','Delivered','Marketplace',0.00),
(91,1,107,'2025-05-06','Hyderabad','Delivered','Marketplace',0.00),
(92,21,108,'2025-02-09','Delhi','Delivered','Marketplace',0.00),
(93,20,109,'2025-05-04','Kolkata','Delivered','Marketplace',0.00),
(94,11,104,'2025-01-23','Kolkata','Processing','Mobile App',0.00),
(95,25,108,'2025-05-26','Lucknow','Shipped','Marketplace',0.00),
(96,1,108,'2025-03-25','Delhi','Delivered','Marketplace',0.00),
(97,26,105,'2025-03-29','Mumbai','Processing','Marketplace',0.00),
(98,18,101,'2025-05-13','Kolkata','Delivered','Phone',0.00),
(99,16,109,'2025-03-03','Mumbai','Shipped','Phone',0.00),
(100,15,101,'2025-01-24','Bengaluru','Delivered','Mobile App',0.00);

-- ORDER_ITEMS: 150 records
INSERT INTO Order_Items VALUES

(1,1,203,1,1800,10),
(2,1,206,4,9500,15),
(3,2,216,1,3200,0),
(4,2,210,3,2800,5),
(5,3,215,2,700,5),
(6,3,203,2,1800,10),
(7,4,204,2,1200,0),
(8,4,218,3,500,0),
(9,5,203,2,1800,5),
(10,5,202,3,24000,10),
(11,6,204,3,1200,10),
(12,6,215,3,700,15),
(13,7,218,4,500,0),
(14,7,216,1,3200,10),
(15,8,211,1,18000,0),
(16,8,209,2,16000,15),
(17,9,219,3,12500,15),
(18,9,201,1,55000,0),
(19,10,216,4,3200,5),
(20,10,217,2,1100,15),
(21,11,214,1,6500,10),
(22,11,216,3,3200,10),
(23,12,211,1,18000,0),
(24,12,220,3,11500,10),
(25,13,216,4,3200,15),
(26,13,210,1,2800,10),
(27,14,203,3,1800,5),
(28,14,211,1,18000,10),
(29,15,217,4,1100,10),
(30,15,201,1,55000,0),
(31,16,217,4,1100,10),
(32,16,212,1,1500,0),
(33,17,209,2,16000,5),
(34,17,218,4,500,10),
(35,18,204,2,1200,0),
(36,18,201,3,55000,15),
(37,19,201,4,55000,0),
(38,19,218,2,500,0),
(39,20,215,2,700,10),
(40,20,204,3,1200,15),
(41,21,209,4,16000,10),
(42,21,214,2,6500,10),
(43,22,218,4,500,0),
(44,22,205,2,7200,0),
(45,23,209,3,16000,15),
(46,23,214,3,6500,0),
(47,24,210,4,2800,0),
(48,24,220,4,11500,15),
(49,25,216,3,3200,15),
(50,25,212,4,1500,10),
(51,26,211,2,18000,15),
(52,26,207,4,14500,0),
(53,27,214,3,6500,10),
(54,27,202,4,24000,10),
(55,28,205,1,7200,0),
(56,28,216,3,3200,0),
(57,29,215,4,700,0),
(58,29,204,2,1200,10),
(59,30,205,4,7200,5),
(60,30,203,3,1800,15),
(61,31,213,3,5800,15),
(62,31,203,4,1800,5),
(63,32,216,1,3200,15),
(64,32,218,1,500,0),
(65,33,210,1,2800,10),
(66,33,208,1,650,0),
(67,34,215,3,700,0),
(68,34,206,1,9500,5),
(69,35,202,3,24000,5),
(70,35,210,4,2800,0),
(71,36,208,4,650,15),
(72,36,217,2,1100,0),
(73,37,206,4,9500,15),
(74,37,203,2,1800,10),
(75,38,219,2,12500,10),
(76,38,205,3,7200,10),
(77,39,209,4,16000,5),
(78,39,201,2,55000,0),
(79,40,215,3,700,10),
(80,40,212,3,1500,10),
(81,41,210,4,2800,10),
(82,41,207,1,14500,0),
(83,42,213,3,5800,15),
(84,42,219,3,12500,5),
(85,43,201,3,55000,0),
(86,43,213,1,5800,15),
(87,44,216,2,3200,15),
(88,44,210,3,2800,0),
(89,45,207,2,14500,0),
(90,45,209,1,16000,5),
(91,46,215,3,700,0),
(92,46,202,1,24000,5),
(93,47,211,2,18000,0),
(94,47,214,2,6500,15),
(95,48,212,3,1500,0),
(96,48,217,3,1100,10),
(97,49,210,1,2800,10),
(98,49,211,1,18000,0),
(99,50,208,3,650,0),
(100,50,213,4,5800,0),
(101,51,209,1,16000,10),
(102,52,212,3,1500,15),
(103,53,213,3,5800,0),
(104,54,208,4,650,0),
(105,55,220,3,11500,15),
(106,56,208,1,650,10),
(107,57,210,4,2800,0),
(108,58,205,1,7200,0),
(109,59,210,4,2800,0),
(110,60,204,2,1200,15),
(111,61,205,4,7200,10),
(112,62,212,4,1500,15),
(113,63,205,4,7200,0),
(114,64,216,4,3200,5),
(115,65,202,3,24000,0),
(116,66,215,4,700,0),
(117,67,212,1,1500,5),
(118,68,218,3,500,0),
(119,69,213,3,5800,0),
(120,70,204,4,1200,0),
(121,71,207,1,14500,0),
(122,72,211,2,18000,0),
(123,73,219,2,12500,0),
(124,74,218,2,500,15),
(125,75,207,2,14500,5),
(126,76,205,1,7200,5),
(127,77,205,2,7200,15),
(128,78,209,2,16000,0),
(129,79,201,2,55000,0),
(130,80,212,2,1500,15),
(131,81,211,1,18000,0),
(132,82,209,1,16000,0),
(133,83,214,1,6500,0),
(134,84,216,4,3200,5),
(135,85,217,1,1100,10),
(136,86,217,2,1100,15),
(137,87,202,3,24000,10),
(138,88,201,1,55000,10),
(139,89,213,4,5800,0),
(140,90,216,4,3200,0),
(141,91,203,3,1800,15),
(142,92,205,1,7200,0),
(143,93,209,3,16000,10),
(144,94,220,3,11500,10),
(145,95,217,4,1100,0),
(146,96,204,2,1200,10),
(147,97,215,2,700,10),
(148,98,211,4,18000,10),
(149,99,214,1,6500,5),
(150,100,214,3,6500,5);

-- PAYMENTS: 100 records
INSERT INTO Payments VALUES

(1,1,'2025-05-06','Credit Card','Failed',33920.00),
(2,2,'2025-05-03','UPI','Successful',11180.00),
(3,3,'2025-06-26','UPI','Successful',4570.00),
(4,4,'2025-04-08','Wallet','Successful',3900.00),
(5,5,'2025-02-27','Cash on Delivery','Successful',68220.00),
(6,6,'2025-01-04','Cash on Delivery','Successful',5025.00),
(7,7,'2025-01-09','Net Banking','Successful',4880.00),
(8,8,'2025-05-07','Net Banking','Successful',45200.00),
(9,9,'2025-04-17','UPI','Successful',86875.00),
(10,10,'2025-04-18','Debit Card','Failed',14030.00),
(11,11,'2025-06-17','Cash on Delivery','Successful',14490.00),
(12,12,'2025-03-07','Net Banking','Successful',49050.00),
(13,13,'2025-02-16','Debit Card','Successful',13400.00),
(14,14,'2025-01-27','UPI','Successful',21330.00),
(15,15,'2025-02-14','Credit Card','Successful',58960.00),
(16,16,'2025-01-18','Cash on Delivery','Successful',5460.00),
(17,17,'2025-03-17','Cash on Delivery','Successful',32200.00),
(18,18,'2025-03-17','Cash on Delivery','Failed',142650.00),
(19,19,'2025-01-17','Debit Card','Pending',221000.00),
(20,20,'2025-01-22','Wallet','Successful',4320.00),
(21,21,'2025-04-15','Debit Card','Failed',69300.00),
(22,22,'2025-01-11','Credit Card','Successful',16400.00),
(23,23,'2025-02-23','UPI','Successful',60300.00),
(24,24,'2025-06-17','UPI','Successful',50300.00),
(25,25,'2025-06-09','Wallet','Failed',13560.00),
(26,26,'2025-05-11','Net Banking','Successful',88600.00),
(27,27,'2025-03-04','Debit Card','Successful',103950.00),
(28,28,'2025-03-20','Wallet','Failed',16800.00),
(29,29,'2025-03-19','Cash on Delivery','Failed',4960.00),
(30,30,'2025-01-28','Credit Card','Successful',31950.00),
(31,31,'2025-03-31','UPI','Successful',21630.00),
(32,32,'2025-03-07','Net Banking','Successful',3220.00),
(33,33,'2025-01-13','Cash on Delivery','Successful',3170.00),
(34,34,'2025-02-12','Credit Card','Successful',11125.00),
(35,35,'2025-01-31','UPI','Failed',79600.00),
(36,36,'2025-04-05','Debit Card','Successful',4410.00),
(37,37,'2025-03-22','Net Banking','Successful',35540.00),
(38,38,'2025-02-24','UPI','Successful',41940.00),
(39,39,'2025-04-17','UPI','Successful',170800.00),
(40,40,'2025-02-16','Credit Card','Successful',5940.00),
(41,41,'2025-06-22','Debit Card','Successful',24580.00),
(42,42,'2025-05-01','Net Banking','Successful',50415.00),
(43,43,'2025-02-28','Credit Card','Successful',169930.00),
(44,44,'2025-03-14','Cash on Delivery','Failed',13840.00),
(45,45,'2025-05-13','Cash on Delivery','Successful',44200.00),
(46,46,'2025-03-09','UPI','Successful',24900.00),
(47,47,'2025-06-04','UPI','Successful',47050.00),
(48,48,'2025-05-12','UPI','Successful',7470.00),
(49,49,'2025-04-24','Net Banking','Successful',20520.00),
(50,50,'2025-01-20','Wallet','Successful',25150.00),
(51,51,'2025-05-10','Net Banking','Successful',14400.00),
(52,52,'2025-03-18','Credit Card','Successful',3825.00),
(53,53,'2025-06-25','Net Banking','Successful',17400.00),
(54,54,'2025-01-02','UPI','Successful',2600.00),
(55,55,'2025-06-05','Credit Card','Successful',29325.00),
(56,56,'2025-05-12','Cash on Delivery','Successful',585.00),
(57,57,'2025-03-15','Wallet','Successful',11200.00),
(58,58,'2025-06-23','Credit Card','Successful',7200.00),
(59,59,'2025-01-12','Cash on Delivery','Failed',11200.00),
(60,60,'2025-06-13','Cash on Delivery','Successful',2040.00),
(61,61,'2025-03-05','Debit Card','Successful',25920.00),
(62,62,'2025-04-21','Credit Card','Successful',5100.00),
(63,63,'2025-03-05','Debit Card','Successful',28800.00),
(64,64,'2025-05-26','Credit Card','Successful',12160.00),
(65,65,'2025-05-12','UPI','Successful',72000.00),
(66,66,'2025-05-04','Net Banking','Successful',2800.00),
(67,67,'2025-03-14','Cash on Delivery','Successful',1425.00),
(68,68,'2025-01-22','Wallet','Successful',1500.00),
(69,69,'2025-01-23','Debit Card','Successful',17400.00),
(70,70,'2025-02-26','Debit Card','Successful',4800.00),
(71,71,'2025-04-17','Net Banking','Successful',14500.00),
(72,72,'2025-06-29','Debit Card','Successful',36000.00),
(73,73,'2025-04-02','Cash on Delivery','Successful',25000.00),
(74,74,'2025-05-21','Net Banking','Successful',850.00),
(75,75,'2025-04-23','Debit Card','Successful',27550.00),
(76,76,'2025-04-14','Cash on Delivery','Successful',6840.00),
(77,77,'2025-01-08','Net Banking','Successful',12240.00),
(78,78,'2025-04-22','UPI','Successful',32000.00),
(79,79,'2025-04-10','Wallet','Successful',110000.00),
(80,80,'2025-03-15','Net Banking','Successful',2550.00),
(81,81,'2025-05-21','Credit Card','Failed',18000.00),
(82,82,'2025-01-19','UPI','Pending',16000.00),
(83,83,'2025-06-10','Wallet','Successful',6500.00),
(84,84,'2025-05-27','Credit Card','Successful',12160.00),
(85,85,'2025-02-14','Net Banking','Successful',990.00),
(86,86,'2025-03-23','Cash on Delivery','Failed',1870.00),
(87,87,'2025-04-09','Credit Card','Failed',64800.00),
(88,88,'2025-06-27','Net Banking','Successful',49500.00),
(89,89,'2025-06-04','Wallet','Successful',23200.00),
(90,90,'2025-04-22','Wallet','Successful',12800.00),
(91,91,'2025-05-07','UPI','Successful',4590.00),
(92,92,'2025-02-10','Debit Card','Successful',7200.00),
(93,93,'2025-05-06','Cash on Delivery','Successful',43200.00),
(94,94,'2025-01-24','UPI','Successful',31050.00),
(95,95,'2025-05-26','Debit Card','Successful',4400.00),
(96,96,'2025-03-27','Wallet','Successful',2160.00),
(97,97,'2025-03-29','Cash on Delivery','Successful',1260.00),
(98,98,'2025-05-13','Debit Card','Successful',64800.00),
(99,99,'2025-03-05','Debit Card','Successful',6175.00),
(100,100,'2025-01-26','Wallet','Successful',18525.00);

-- RETURNS: 15 records
INSERT INTO Returns VALUES

(1,95,216,'2025-06-04','Wrong Item','Approved',2720.0),
(2,88,210,'2025-07-02','Size Issue','Rejected',2800),
(3,68,205,'2025-02-04','Wrong Item','Rejected',6120.0),
(4,12,220,'2025-03-13','Not as Described','Pending',19550.0),
(5,83,208,'2025-06-26','Not as Described','Approved',1300),
(6,86,218,'2025-03-31','Wrong Item','Pending',900.0),
(7,55,219,'2025-06-22','Not as Described','Rejected',22500.0),
(8,66,217,'2025-05-18','Late Delivery','Approved',935.0),
(9,47,209,'2025-06-06','Late Delivery','Approved',28800.0),
(10,3,217,'2025-07-02','Wrong Item','Pending',1870.0),
(11,40,215,'2025-03-06','Damaged Product','Approved',630.0),
(12,24,215,'2025-06-29','Damaged Product','Pending',630.0),
(13,28,217,'2025-04-02','Damaged Product','Pending',990.0),
(14,44,208,'2025-03-16','Size Issue','Approved',1105.0),
(15,99,205,'2025-03-07','Wrong Item','Rejected',12960.0);

-- Set order totals from order items

UPDATE Orders SET order_total=33920.00 WHERE order_id=1;
UPDATE Orders SET order_total=11180.00 WHERE order_id=2;
UPDATE Orders SET order_total=4570.00 WHERE order_id=3;
UPDATE Orders SET order_total=3900.00 WHERE order_id=4;
UPDATE Orders SET order_total=68220.00 WHERE order_id=5;
UPDATE Orders SET order_total=5025.00 WHERE order_id=6;
UPDATE Orders SET order_total=4880.00 WHERE order_id=7;
UPDATE Orders SET order_total=45200.00 WHERE order_id=8;
UPDATE Orders SET order_total=86875.00 WHERE order_id=9;
UPDATE Orders SET order_total=14030.00 WHERE order_id=10;
UPDATE Orders SET order_total=14490.00 WHERE order_id=11;
UPDATE Orders SET order_total=49050.00 WHERE order_id=12;
UPDATE Orders SET order_total=13400.00 WHERE order_id=13;
UPDATE Orders SET order_total=21330.00 WHERE order_id=14;
UPDATE Orders SET order_total=58960.00 WHERE order_id=15;
UPDATE Orders SET order_total=5460.00 WHERE order_id=16;
UPDATE Orders SET order_total=32200.00 WHERE order_id=17;
UPDATE Orders SET order_total=142650.00 WHERE order_id=18;
UPDATE Orders SET order_total=221000.00 WHERE order_id=19;
UPDATE Orders SET order_total=4320.00 WHERE order_id=20;
UPDATE Orders SET order_total=69300.00 WHERE order_id=21;
UPDATE Orders SET order_total=16400.00 WHERE order_id=22;
UPDATE Orders SET order_total=60300.00 WHERE order_id=23;
UPDATE Orders SET order_total=50300.00 WHERE order_id=24;
UPDATE Orders SET order_total=13560.00 WHERE order_id=25;
UPDATE Orders SET order_total=88600.00 WHERE order_id=26;
UPDATE Orders SET order_total=103950.00 WHERE order_id=27;
UPDATE Orders SET order_total=16800.00 WHERE order_id=28;
UPDATE Orders SET order_total=4960.00 WHERE order_id=29;
UPDATE Orders SET order_total=31950.00 WHERE order_id=30;
UPDATE Orders SET order_total=21630.00 WHERE order_id=31;
UPDATE Orders SET order_total=3220.00 WHERE order_id=32;
UPDATE Orders SET order_total=3170.00 WHERE order_id=33;
UPDATE Orders SET order_total=11125.00 WHERE order_id=34;
UPDATE Orders SET order_total=79600.00 WHERE order_id=35;
UPDATE Orders SET order_total=4410.00 WHERE order_id=36;
UPDATE Orders SET order_total=35540.00 WHERE order_id=37;
UPDATE Orders SET order_total=41940.00 WHERE order_id=38;
UPDATE Orders SET order_total=170800.00 WHERE order_id=39;
UPDATE Orders SET order_total=5940.00 WHERE order_id=40;
UPDATE Orders SET order_total=24580.00 WHERE order_id=41;
UPDATE Orders SET order_total=50415.00 WHERE order_id=42;
UPDATE Orders SET order_total=169930.00 WHERE order_id=43;
UPDATE Orders SET order_total=13840.00 WHERE order_id=44;
UPDATE Orders SET order_total=44200.00 WHERE order_id=45;
UPDATE Orders SET order_total=24900.00 WHERE order_id=46;
UPDATE Orders SET order_total=47050.00 WHERE order_id=47;
UPDATE Orders SET order_total=7470.00 WHERE order_id=48;
UPDATE Orders SET order_total=20520.00 WHERE order_id=49;
UPDATE Orders SET order_total=25150.00 WHERE order_id=50;
UPDATE Orders SET order_total=14400.00 WHERE order_id=51;
UPDATE Orders SET order_total=3825.00 WHERE order_id=52;
UPDATE Orders SET order_total=17400.00 WHERE order_id=53;
UPDATE Orders SET order_total=2600.00 WHERE order_id=54;
UPDATE Orders SET order_total=29325.00 WHERE order_id=55;
UPDATE Orders SET order_total=585.00 WHERE order_id=56;
UPDATE Orders SET order_total=11200.00 WHERE order_id=57;
UPDATE Orders SET order_total=7200.00 WHERE order_id=58;
UPDATE Orders SET order_total=11200.00 WHERE order_id=59;
UPDATE Orders SET order_total=2040.00 WHERE order_id=60;
UPDATE Orders SET order_total=25920.00 WHERE order_id=61;
UPDATE Orders SET order_total=5100.00 WHERE order_id=62;
UPDATE Orders SET order_total=28800.00 WHERE order_id=63;
UPDATE Orders SET order_total=12160.00 WHERE order_id=64;
UPDATE Orders SET order_total=72000.00 WHERE order_id=65;
UPDATE Orders SET order_total=2800.00 WHERE order_id=66;
UPDATE Orders SET order_total=1425.00 WHERE order_id=67;
UPDATE Orders SET order_total=1500.00 WHERE order_id=68;
UPDATE Orders SET order_total=17400.00 WHERE order_id=69;
UPDATE Orders SET order_total=4800.00 WHERE order_id=70;
UPDATE Orders SET order_total=14500.00 WHERE order_id=71;
UPDATE Orders SET order_total=36000.00 WHERE order_id=72;
UPDATE Orders SET order_total=25000.00 WHERE order_id=73;
UPDATE Orders SET order_total=850.00 WHERE order_id=74;
UPDATE Orders SET order_total=27550.00 WHERE order_id=75;
UPDATE Orders SET order_total=6840.00 WHERE order_id=76;
UPDATE Orders SET order_total=12240.00 WHERE order_id=77;
UPDATE Orders SET order_total=32000.00 WHERE order_id=78;
UPDATE Orders SET order_total=110000.00 WHERE order_id=79;
UPDATE Orders SET order_total=2550.00 WHERE order_id=80;
UPDATE Orders SET order_total=18000.00 WHERE order_id=81;
UPDATE Orders SET order_total=16000.00 WHERE order_id=82;
UPDATE Orders SET order_total=6500.00 WHERE order_id=83;
UPDATE Orders SET order_total=12160.00 WHERE order_id=84;
UPDATE Orders SET order_total=990.00 WHERE order_id=85;
UPDATE Orders SET order_total=1870.00 WHERE order_id=86;
UPDATE Orders SET order_total=64800.00 WHERE order_id=87;
UPDATE Orders SET order_total=49500.00 WHERE order_id=88;
UPDATE Orders SET order_total=23200.00 WHERE order_id=89;
UPDATE Orders SET order_total=12800.00 WHERE order_id=90;
UPDATE Orders SET order_total=4590.00 WHERE order_id=91;
UPDATE Orders SET order_total=7200.00 WHERE order_id=92;
UPDATE Orders SET order_total=43200.00 WHERE order_id=93;
UPDATE Orders SET order_total=31050.00 WHERE order_id=94;
UPDATE Orders SET order_total=4400.00 WHERE order_id=95;
UPDATE Orders SET order_total=2160.00 WHERE order_id=96;
UPDATE Orders SET order_total=1260.00 WHERE order_id=97;
UPDATE Orders SET order_total=64800.00 WHERE order_id=98;
UPDATE Orders SET order_total=6175.00 WHERE order_id=99;
UPDATE Orders SET order_total=18525.00 WHERE order_id=100;

-- RECORD COUNT VALIDATION
SELECT COUNT(*) AS customers_count FROM Customers;
SELECT COUNT(*) AS employees_count FROM Employees;
SELECT COUNT(*) AS products_count FROM Products;
SELECT COUNT(*) AS orders_count FROM Orders;
SELECT COUNT(*) AS order_items_count FROM Order_Items;
SELECT COUNT(*) AS payments_count FROM Payments;
SELECT COUNT(*) AS returns_count FROM Returns;

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Employees;
SELECT product_name, unit_price FROM Products;

SELECT * FROM Customers
WHERE city = "Delhi";

SELECT * FROM orders
WHERE order_status = "Delivered";

SELECT * FROM Orders
WHERE order_status = 'Cancelled';

SELECT * FROM payments
WHERE payment_status = "Failed";

SELECT * FROM Customers
WHERE customer_segment = "Premium";

SELECT * FROM Employees
WHERE monthly_salary > 10000;

SELECT product_name, stock_quantity, reorder_level FROM Products;
SELECT *FROM Returns;


UPDATE Customers
SET 
   city = "Siwan",
   state = "Bihar"
WHERE customer_id = 1;

UPDATE Employees
SET monthly_salary = 300000
WHERE employee_id = 101;

UPDATE Products
SET unit_price = 300000
WHERE product_id = 201;

UPDATE Products
SET stock_quantity = 120
WHERE product_id = 201;

UPDATE orders
SET order_status = "Cancelled"
WHERE order_id = 2;

UPDATE Payments
SET payment_status = 'Successful'
WHERE Payment_id = 1;

UPDATE Customers
SET customer_segment = 'Regular'
WHERE customer_id = 1;

UPDATE Products
SET brand = 'NewTech'
WHERE product_id = 201;

INSERT INTO Customers
    (customer_id, customer_name, city, state, signup_date, customer_segment)
VALUES
    (9999, 'Test Customer', 'Patna', 'Bihar', '2026-01-01', 'New');

DELETE FROM Customers
WHERE customer_id = 9999;

SELECT * FROM Customers
WHERE customer_id = 1;

SELECT * FROM Employees
WHERE employee_id = 101;

SELECT product_name, unit_price, stock_quantity, brand FROM Products
WHERE product_id = 201;

SELECT * FROM Orders
WHERE order_id = 1;

SELECT * FROM Payments
WHERE payment_id = 1;

SELECT * FROM Customers
WHERE customer_id = 1;

SELECT * FROM Customers
WHERE customer_id = 9999;



SELECT * FROM Orders
WHERE city = "Delhi" AND order_status = "Delivered";

SELECT * FROM Orders
WHERE city = "Patna" OR city = "Mumbai";

SELECT * FROM Orders
WHERE NOT order_status = "Cancelled";

SELECT * FROM Products
WHERE unit_price BETWEEN 5000 AND 20000;

SELECT * FROM Payments
WHERE payment_method IN ("UPI", "Credit Card", "Wallet");

SELECT * FROM Customers
WHERE customer_name LIKE "A%";

SELECT * FROM Products
WHERE product_name LIKE "%Phone%";

SELECT * FROM Orders
WHERE order_status NOT IN ("Cancelled","Processing");

SELECT * FROM Orders
WHERE order_date BETWEEN "2025-01-01" AND "2025-03-31";

SELECT * FROM Orders
WHERE order_status = "Delivered" AND (city = "Delhi" OR city = "Patna");


SELECT * FROM Products
ORDER BY unit_price DESC
LIMIT 5;

SELECT * FROM Products
ORDER BY unit_price ASC
LIMIT 5;

SELECT * FROM Orders
ORDER BY order_total DESC
LIMIT 10;

SELECT * FROM Orders
ORDER BY order_date DESC
LIMIT 10;

SELECT * FROM Employees
ORDER BY monthly_salary DESC
LIMIT 5;

SELECT * FROM Products
ORDER BY stock_quantity ASC
LIMIT 5;

SELECT * FROM Returns
ORDER BY refund_amount DESC;

SELECT * FROM Orders
ORDER BY order_total DESC;

SELECT * FROM Orders
ORDER BY order_id ASC
LIMIT 10 
OFFSET 10;

SELECT * FROM Products
ORDER BY unit_price DESC
LIMIT 5 
OFFSET 0;

SELECT * FROM Products
ORDER BY unit_price DESC
LIMIT 5 
OFFSET 5;

SELECT * FROM orders;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM employees;
SELECT * FROM Returns;
SELECT * FROM Payments;
SELECT * FROM order_items;