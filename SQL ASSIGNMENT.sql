CREATE DATABASE ECommerceDB;

USE ECommerceDB;

CREATE TABLE categories(
categoryID INT PRIMARY KEY,
categoryName VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE products(
productID INT PRIMARY KEY,
productName VARCHAR(100) NOT NULL UNIQUE,
categoryID INT REFERENCES categories(categoryID),
price DECIMAL(10,2) NOT NULL,
stockquantity INT
);


CREATE TABLE customers(
customerID INT PRIMARY KEY,
customername VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
joindate DATE
);


CREATE TABLE orders(
orderID INT PRIMARY KEY,
customerID INT REFERENCES customers(customerID),
orderdate DATE NOT NULL,
totalamount DECIMAL(10,2)
);


INSERT INTO categories
VALUES
(1,'Electronics'),
(2, 'Books'),
(3,'Home Goods'),
(4,'Apparel');


INSERT INTO products
VALUES
(101,'Laptop Pro',1,1200.00,50),
(102,'SQL Handbook',2,45.50,200),
(103,'Smart Speaker',1,99.99,150),
(104,'Coffee Maker',3,75.00,80),
(105,'Novel: The Great SQL',2,25.00,120),
(106,'Wireless Earbuds',1,150.00,100),
(107,'Blender X',3,120.00,60),
(108,'T-Shirt Casual',4,20.00,300);


INSERT INTO customers
VALUES
(1,'Alice Wonderland','alice@example.com','2023-01-10'),
(2,'Bob the Builder','bob@example.com','2022-11-25'),
(3,'Charlie Chaplin','charlie@example.com','2023-03-01'),
(4,'Diana Prince','diana@example.com','2021-04-26');

INSERT INTO orders
VALUES
(1001,1,'2023-04-26',1245.50),
(1002,2,'2023-10-12',99.99),
(1003,1,'2023-07-01',145.00),
(1004,3,'2023-01-14',150.00),
(1005,2,'2023-09-24',120.00),
(1006,1,'2023-06-19',20.00);

##Q7 --------------------------------------
SELECT
c.customername,
c.email,
COUNT(o.orderID) as TotalNumberofOrders
FROM customers c
LEFT JOIN orders o 
    ON c.customerID = o.customerID
GROUP BY c.CustomerName, c.Email
ORDER BY c.CustomerName DESC;

#Q8 -----------------------------Q8------------------

SELECT 
p.productname,
p.price,
p.stockquantity,
c.categoryname
FROM products p
JOIN categories c
	ON p.categoryID = c.categoryID
ORDER BY c.categoryname,p.productname;

#Q9 ----------Q9---------------

WITH RankedProducts AS (
    SELECT 
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryName 
            ORDER BY p.Price DESC
        ) AS rn
    FROM Products p
    JOIN Categories c
        ON p.CategoryID = c.CategoryID
)

SELECT CategoryName, ProductName, Price
FROM RankedProducts
WHERE rn <= 2;


#Q10--------------------Q10-------------------
USE sakila;
SHOW TABLES;

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS CustomerName,
    c.email,
    SUM(p.amount) AS TotalSpent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
ORDER BY TotalSpent DESC
LIMIT 5;

#Q10 (ii)----------------------------
SELECT 
    cat.name AS CategoryName,
    COUNT(r.rental_id) AS RentalCount
FROM category cat
JOIN film_category fc ON cat.category_id = fc.category_id
JOIN inventory i ON fc.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY cat.name
ORDER BY RentalCount DESC
LIMIT 3;

#(iii)--------------------------
SELECT 
    s.store_id,
    COUNT(i.inventory_id) AS TotalFilms,
    SUM(CASE WHEN r.rental_id IS NULL THEN 1 ELSE 0 END) AS NeverRented
FROM store s
JOIN inventory i ON s.store_id = i.store_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY s.store_id;

#(iv)-------------------------------

SELECT 
    MONTH(payment_date) AS Month,
    SUM(amount) AS TotalRevenue
FROM payment
WHERE YEAR(payment_date) = 2023
GROUP BY MONTH(payment_date)
ORDER BY Month;

#(V)--------------------------------------

SELECT 
    c.customer_id,
    CONCAT(c.first_name,' ',c.last_name) AS CustomerName,
    COUNT(r.rental_id) AS TotalRentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY c.customer_id
HAVING COUNT(r.rental_id) > 10;































