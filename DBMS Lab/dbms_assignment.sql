-- Online Store Database Assignment (Functions & Aggregation)
-- Author: Shakil

-- Step 1: Create database (optional)
CREATE DATABASE IF NOT EXISTS online_store;
USE online_store;

-- Step 2: Drop existing table if any
DROP TABLE IF EXISTS Orders;

-- Step 3: Create Orders table
CREATE TABLE Orders (
  order_id      INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  order_amount  DECIMAL(10,2),
  order_date    DATE,
  region        VARCHAR(50)
);

-- Step 4: Insert sample data (15 records)
INSERT INTO Orders (order_id, customer_name, order_amount, order_date, region) VALUES
(1,  'Alice',   450.50, '2025-01-15', 'North'),
(2,  'Bob',     300.00, '2025-01-20', 'East'),
(3,  'Charlie', 800.00, '2025-02-02', 'West'),
(4,  'Diana',   120.00, '2025-02-10', 'South'),
(5,  'Evan',    999.99, '2025-02-14', 'Central'),
(6,  'Farah',   350.00, '2025-03-01', 'North'),
(7,  'Gopal',    50.00, '2025-03-05', 'East'),
(8,  'Hana',    400.00, '2025-03-12', 'West'),
(9,  'Imran',   275.75, '2025-03-20', 'South'),
(10, 'Alice',   620.00, '2025-04-04', 'North'),
(11, 'Bob',     200.00, '2025-04-15', 'East'),
(12, 'Charlie', 250.00, '2025-05-09', 'West'),
(13, 'Farah',   700.00, '2025-05-20', 'Central'),
(14, 'Hana',    700.00, '2025-06-01', 'West'),
(15, 'Alice',   150.25, '2025-06-18', 'North');

-- =========================
-- Task 2: Aggregate Queries
-- =========================

-- 2.1 Total number of orders
SELECT COUNT(*) AS total_orders
FROM Orders;

-- 2.2 Total revenue
SELECT ROUND(SUM(order_amount), 2) AS total_revenue
FROM Orders;

-- 2.3 Average order value
SELECT ROUND(AVG(order_amount), 2) AS avg_order_value
FROM Orders;

-- 2.4 Highest order amount
SELECT order_id, customer_name, order_amount
FROM Orders
ORDER BY order_amount DESC
LIMIT 1;

-- 2.5 Lowest order amount
SELECT order_id, customer_name, order_amount
FROM Orders
ORDER BY order_amount ASC
LIMIT 1;

-- ===============================
-- Task 3: Grouping & Aggregation
-- ===============================

-- 3.1 Total revenue per customer
SELECT
  customer_name,
  ROUND(SUM(order_amount), 2) AS total_spent
FROM Orders
GROUP BY customer_name
ORDER BY total_spent DESC;

-- 3.2 Number of orders per region
SELECT
  region,
  COUNT(*) AS orders_count
FROM Orders
GROUP BY region
ORDER BY orders_count DESC;

-- 3.3 Customers with total order value above 1000
SELECT
  customer_name,
  ROUND(SUM(order_amount), 2) AS total_spent
FROM Orders
GROUP BY customer_name
HAVING SUM(order_amount) > 1000
ORDER BY total_spent DESC;

-- 3.4 Regions with average order value above 300
SELECT
  region,
  ROUND(AVG(order_amount), 2) AS avg_order_value
FROM Orders
GROUP BY region
HAVING AVG(order_amount) > 300
ORDER BY avg_order_value DESC;
