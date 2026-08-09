-- =========================================================
-- Part 1 — Database Creation
-- =========================================================

DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- 1. Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(50)
);

-- 2. Categories Table
CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- 3. Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT,
    category_id INT,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id)
        REFERENCES Categories(category_id)
);

-- 4. Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

-- =========================================================
-- Part 2 — Insert Data
-- Requirement:
-- 5 Customers
-- 5 Categories
-- 10 Products
-- 8 Orders
-- =========================================================

-- Insert Customers
INSERT INTO Customers (customer_id, name, email, phone, city) VALUES
(1, 'Arif Hasan', 'arif@gmail.com', '01711111111', 'Dhaka'),
(2, 'Nusrat Jahan', 'nusrat@gmail.com', '01822222222', 'Chattogram'),
(3, 'Abdullah Al Mamun', 'mamun@gmail.com', '01933333333', 'Dhaka'),
(4, 'Sadia Islam', 'sadia@gmail.com', '01644444444', 'Rajshahi'),
(5, 'Rafi Ahmed', 'rafi@gmail.com', '01555555555', 'Khulna');

-- Insert Categories
INSERT INTO Categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Fashion'),
(3, 'Grocery'),
(4, 'Home Appliance'),
(5, 'Books');

-- Insert Products
INSERT INTO Products (product_id, product_name, price, stock, category_id) VALUES
(1, 'Laptop', 65000.00, 12, 1),
(2, 'Smart Phone', 25000.00, 20, 1),
(3, 'Bluetooth Headphone', 2500.00, 8, 1),
(4, 'T-Shirt', 800.00, 40, 2),
(5, 'Jeans Pant', 1800.00, 15, 2),
(6, 'Rice 25KG', 1500.00, 25, 3),
(7, 'Cooking Oil 5L', 900.00, 30, 3),
(8, 'Electric Fan', 3500.00, 7, 4),
(9, 'Python Programming Book', 1200.00, 10, 5),
(10, 'Feature Phone', 1800.00, 18, 1);

-- Insert Orders
INSERT INTO Orders (order_id, customer_id, order_date, total_amount) VALUES
(1, 1, '2026-07-01', 65000.00),
(2, 2, '2026-07-03', 25000.00),
(3, 3, '2026-07-05', 4300.00),
(4, 1, '2026-07-07', 2500.00),
(5, 4, '2026-07-10', 3500.00),
(6, 2, '2026-07-12', 900.00),
(7, 3, '2026-07-15', 1200.00),
(8, 1, '2026-07-18', 78000.00);

-- Show inserted data
SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;

-- =========================================================
-- Part 3 — Update
-- =========================================================

-- 1. Update Laptop price
UPDATE Products
SET price = 68000.00
WHERE product_name = 'Laptop';

-- 2. Update Customer city
UPDATE Customers
SET city = 'Dhaka'
WHERE customer_id = 2;

-- 3. Update Product stock after selling
UPDATE Products
SET stock = stock - 2
WHERE product_id = 2;

-- Check updated data
SELECT * FROM Products WHERE product_name = 'Laptop';
SELECT * FROM Customers WHERE customer_id = 2;
SELECT * FROM Products WHERE product_id = 2;

-- =========================================================
-- Part 4 — Delete
-- =========================================================

-- Delete one customer
-- Customer 5 has no orders, so this will not violate the foreign key.
DELETE FROM Customers
WHERE customer_id = 5;

-- Delete one product
DELETE FROM Products
WHERE product_id = 10;

-- Check after deletion
SELECT * FROM Customers;
SELECT * FROM Products;

-- =========================================================
-- Part 5 — Basic Queries
-- =========================================================

-- 1. Show all customers
SELECT * FROM Customers;

-- 2. Show all products
SELECT * FROM Products;

-- 3. Show products whose price is greater than 1000
SELECT *
FROM Products
WHERE price > 1000;

-- 4. Show products whose stock is less than 10
SELECT *
FROM Products
WHERE stock < 10;

-- 5. Show customers from Dhaka
SELECT *
FROM Customers
WHERE city = 'Dhaka';

-- 6. Sort products by price (Highest to Lowest)
SELECT *
FROM Products
ORDER BY price DESC;

-- 7. Sort customers alphabetically
SELECT *
FROM Customers
ORDER BY name ASC;

-- 8. Show the first 5 products
SELECT *
FROM Products
LIMIT 5;

-- 9. Count total customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 10. Calculate the average product price
SELECT AVG(price) AS average_product_price
FROM Products;

-- =========================================================
-- Part 6 — Aggregate Functions
-- =========================================================

-- Maximum product price
SELECT MAX(price) AS maximum_product_price
FROM Products;

-- Minimum product price
SELECT MIN(price) AS minimum_product_price
FROM Products;

-- Total stock
SELECT SUM(stock) AS total_stock
FROM Products;

-- Average stock
SELECT AVG(stock) AS average_stock
FROM Products;

-- Total number of orders
SELECT COUNT(*) AS total_orders
FROM Orders;

-- =========================================================
-- Part 7 — JOIN Queries
-- =========================================================

-- 1. Show customer name and their orders
SELECT
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
ORDER BY c.name, o.order_date;

-- 2. Show product name with category name
SELECT
    p.product_name,
    c.category_name
FROM Products p
INNER JOIN Categories c
    ON p.category_id = c.category_id
ORDER BY p.product_name;

-- 3. Show order details with customer name
SELECT
    o.order_id,
    c.name AS customer_name,
    o.order_date,
    o.total_amount
FROM Orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- =========================================================
-- Part 8 — Search Queries
-- =========================================================

-- 1. Products containing the word "Phone"
SELECT *
FROM Products
WHERE product_name LIKE '%Phone%';

-- 2. Customers whose name starts with "A"
SELECT *
FROM Customers
WHERE name LIKE 'A%';

-- 3. Products priced between 500 and 3000
SELECT *
FROM Products
WHERE price BETWEEN 500 AND 3000
ORDER BY price;

-- =========================================================
-- Part 9 — Bonus Challenge
-- =========================================================

-- 1. Which product has the highest price?
SELECT product_id, product_name, price
FROM Products
WHERE price = (
    SELECT MAX(price)
    FROM Products
);

-- 2. Which customer placed the largest order?
SELECT
    c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.total_amount
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.total_amount = (
    SELECT MAX(total_amount)
    FROM Orders
);

-- 3. How many products belong to each category?
SELECT
    c.category_id,
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM Categories c
LEFT JOIN Products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY c.category_id;

-- 4. Which category has the most products?
SELECT
    c.category_id,
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM Categories c
LEFT JOIN Products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC
LIMIT 1;

-- 5. List all customers who have placed at least one order
SELECT DISTINCT
    c.customer_id,
    c.name,
    c.email,
    c.phone,
    c.city
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;


