CREATE DATABASE RetailSalesDB;

USE RetailSalesDB;

-- Regions Table
CREATE TABLE regions (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL
);

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    city VARCHAR(50),
    region_id INT,
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    cost DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Details Table
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO regions VALUES
(1, 'North'),
(2, 'South'),
(3, 'East'),
(4, 'West');

INSERT INTO customers VALUES
(101, 'Amit Sharma', 'Male', 'Delhi', 1),
(102, 'Priya Verma', 'Female', 'Mumbai', 4),
(103, 'Rahul Singh', 'Male', 'Chennai', 2),
(104, 'Neha Kapoor', 'Female', 'Kolkata', 3),
(105, 'Arjun Mehta', 'Male', 'Bangalore', 2);

INSERT INTO products VALUES
(201, 'Laptop', 'Electronics', 80000, 60000),
(202, 'Mobile', 'Electronics', 30000, 20000),
(203, 'Headphones', 'Accessories', 2000, 1200),
(204, 'Office Chair', 'Furniture', 7000, 4500),
(205, 'Desk', 'Furniture', 12000, 8000);

INSERT INTO orders VALUES
(301, 101, '2024-01-10'),
(302, 102, '2024-02-15'),
(303, 103, '2024-03-05'),
(304, 104, '2024-03-20'),
(305, 101, '2024-04-01');

INSERT INTO order_details VALUES
(1, 301, 201, 1),
(2, 301, 203, 2),
(3, 302, 202, 1),
(4, 303, 204, 1),
(5, 304, 205, 1),
(6, 305, 202, 1),
(7, 305, 203, 3);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;
SELECT * FROM regions;

-- Total Revenue (Revenue = Price * Quantity)
SELECT 
    SUM(p.price * od.quantity) AS Total_Revenue
FROM order_details od
JOIN products p 
    ON od.product_id = p.product_id;

-- Total Orders & Average Order Value

-- Total Orders
SELECT COUNT(*) AS Total_Orders
FROM orders;

-- Average Order Value
SELECT 
    SUM(p.price * od.quantity) / COUNT(DISTINCT o.order_id) 
    AS Avg_Order_Value
FROM orders o
JOIN order_details od 
    ON o.order_id = od.order_id
JOIN products p 
    ON od.product_id = p.product_id;
   

-- Top 5 Best-Selling Products
SELECT TOP 5
    p.product_name,
    SUM(od.quantity) AS Total_Quantity_Sold
FROM order_details od
JOIN products p 
    ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Total_Quantity_Sold DESC;

-- Most Profitable Products (Profit = (price - cost) × quantity)
SELECT
    p.product_name,
    SUM((p.price - p.cost) * od.quantity) AS Total_Profit
FROM order_details od
JOIN products p 
    ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Total_Profit DESC;

-- Monthly Sales Trend
SELECT 
    FORMAT(o.order_date, 'yyyy-MM') AS Month,
    SUM(p.price * od.quantity) AS Monthly_Revenue
FROM orders o
JOIN order_details od 
    ON o.order_id = od.order_id
JOIN products p 
    ON od.product_id = p.product_id
GROUP BY FORMAT(o.order_date, 'yyyy-MM')
ORDER BY Month;


-- Customer Lifetime Value (CLV)
SELECT 
    c.customer_name,
    SUM(p.price * od.quantity) AS Customer_Lifetime_Value
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_details od 
    ON o.order_id = od.order_id
JOIN products p 
    ON od.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY Customer_Lifetime_Value DESC;

-- Revenue by Region
SELECT 
    r.region_name,
    SUM(p.price * od.quantity) AS Regional_Revenue
FROM regions r
JOIN customers c 
    ON r.region_id = c.region_id
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_details od 
    ON o.order_id = od.order_id
JOIN products p 
    ON od.product_id = p.product_id
GROUP BY r.region_name
ORDER BY Regional_Revenue DESC;


