
-- E-COMMERCE SALES ANALYSIS
-- Database: SQLite

-- 1. CREATE TABLES

CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT
);

CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    price REAL
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

-- 2. INSERT SAMPLE DATA

INSERT INTO Customers VALUES
(1, 'Rahul', 'Bangalore'),
(2, 'Priya', 'Chennai'),
(3, 'Amit', 'Mumbai'),
(4, 'Sneha', 'Delhi');

INSERT INTO Products VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1500),
(104, 'Monitor', 12000),
(105, 'Webcam', 2000);

INSERT INTO Orders VALUES
(1001, 1, 101, 1),
(1002, 2, 102, 2),
(1003, 1, 103, 1),
(1004, 3, 104, 1),
(1005, 2, 101, 1),
(1006, 3, 102, 1);

-- 3. ANALYSIS 1: HIGHEST REVENUE PRODUCT

SELECT
    Products.product_name,
    SUM(Products.price * Orders.quantity) AS revenue
FROM Products
JOIN Orders
ON Products.product_id = Orders.product_id
GROUP BY Products.product_id, Products.product_name
ORDER BY revenue DESC
LIMIT 1;

-- 4. ANALYSIS 2: REVENUE BY PRODUCT

SELECT
    Products.product_name,
    SUM(Products.price * Orders.quantity) AS total_revenue
FROM Products
JOIN Orders
ON Products.product_id = Orders.product_id
GROUP BY Products.product_id, Products.product_name
ORDER BY total_revenue DESC;

-- 5. ANALYSIS 3: CUSTOMER SPENDING

SELECT
    Customers.customer_name,
    Customers.city,
    COALESCE(SUM(Products.price * Orders.quantity), 0) AS total_spent
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
LEFT JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Customers.customer_id,
         Customers.customer_name,
         Customers.city
ORDER BY total_spent DESC;

-- 6. ANALYSIS 4: PRODUCTS NEVER PURCHASED

SELECT
    Products.product_id,
    Products.product_name,
    Products.price
FROM Products
LEFT JOIN Orders
ON Products.product_id = Orders.product_id
WHERE Orders.order_id IS NULL;

-- 7. ANALYSIS 5: AVERAGE REVENUE PER ORDER RECORD

SELECT
    COUNT(*) AS total_orders,
    SUM(Products.price * Orders.quantity) AS total_revenue,
    ROUND(AVG(Products.price * Orders.quantity), 2)
        AS average_revenue_per_order
FROM Orders
JOIN Products
ON Orders.product_id = Products.product_id;

-- 8. ANALYSIS 6: REVENUE BY CITY

SELECT
    Customers.city,
    SUM(Products.price * Orders.quantity) AS total_revenue
FROM Customers
JOIN Orders
ON Customers.customer_id = Orders.customer_id
JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Customers.city
ORDER BY total_revenue DESC;
