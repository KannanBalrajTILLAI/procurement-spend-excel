-- Procurement Spend Analysis: beginner SQL queries (SQLite)
-- Table name: orders (imported from orders.csv). All data is made-up sample data.

-- 1. Total spend by category
SELECT category, SUM(amount) AS total_spend
FROM orders
GROUP BY category
ORDER BY total_spend DESC;

-- 2. Top 5 suppliers by spend
SELECT supplier, SUM(amount) AS total_spend
FROM orders
GROUP BY supplier
ORDER BY total_spend DESC
LIMIT 5;

-- 3. Spend without a contract
SELECT SUM(amount) AS spend_without_contract, COUNT(*) AS number_of_orders
FROM orders
WHERE contract = 'No';

-- 4. Late orders (received after the promised date)
SELECT order_id, supplier, promised_date, received_date
FROM orders
WHERE received_date > promised_date
ORDER BY received_date;

-- 5. On-time rate by supplier (%)
SELECT supplier,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN received_date > promised_date THEN 1 ELSE 0 END) AS late_orders,
       100.0 * SUM(CASE WHEN received_date <= promised_date THEN 1 ELSE 0 END) / COUNT(*) AS on_time_rate
FROM orders
GROUP BY supplier
ORDER BY on_time_rate;
