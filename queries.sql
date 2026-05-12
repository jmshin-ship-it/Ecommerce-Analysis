-- ============================================================
-- E-Commerce Sales Analysis
-- queries.sql — 10 Business Analytics Queries
-- ============================================================


-- ── 1. Monthly Revenue Trends ────────────────────────────────
-- How much revenue did we make each month?
SELECT
    strftime('%Y-%m', o.order_date)    AS month,
    COUNT(DISTINCT o.order_id)         AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;


-- ── 2. Top 5 Best-Selling Products ───────────────────────────
-- Which products sell the most by quantity and revenue?
SELECT
    p.name                               AS product,
    p.category,
    SUM(oi.quantity)                     AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id
ORDER BY total_revenue DESC
LIMIT 5;


-- ── 3. Customer Lifetime Value (CLV) ─────────────────────────
-- How much has each customer spent in total?
SELECT
    c.name                               AS customer,
    c.city,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS lifetime_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY lifetime_value DESC;


-- ── 4. Repeat vs One-Time Buyers ─────────────────────────────
-- What percentage of customers ordered more than once?
SELECT
    CASE WHEN order_count > 1 THEN 'Repeat Buyer' ELSE 'One-Time Buyer' END AS customer_type,
    COUNT(*) AS num_customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
)
GROUP BY customer_type;


-- ── 5. Revenue by Product Category ───────────────────────────
-- Which category drives the most revenue?
SELECT
    p.category,
    COUNT(DISTINCT oi.order_id)          AS total_orders,
    SUM(oi.quantity)                     AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- ── 6. Average Order Value (AOV) by Month ────────────────────
-- Is the average order value growing over time?
SELECT
    strftime('%Y-%m', o.order_date)      AS month,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price) /
          COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;


-- ── 7. Top Rated Products ────────────────────────────────────
-- Which products have the highest average rating?
SELECT
    p.name                               AS product,
    p.category,
    COUNT(r.review_id)                   AS num_reviews,
    ROUND(AVG(r.rating), 2)              AS avg_rating
FROM products p
JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id
HAVING num_reviews >= 1
ORDER BY avg_rating DESC;


-- ── 8. Churn Risk — Customers Who Haven't Ordered Recently ───
-- Which customers haven't ordered in the last 90 days?
SELECT
    c.name,
    c.email,
    MAX(o.order_date)                    AS last_order_date,
    CAST(julianday('2024-12-31') -
         julianday(MAX(o.order_date)) AS INTEGER) AS days_since_last_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING days_since_last_order > 90
ORDER BY days_since_last_order DESC;


-- ── 9. Revenue by State ───────────────────────────────────────
-- Which states generate the most revenue?
SELECT
    c.state,
    COUNT(DISTINCT c.customer_id)        AS num_customers,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM customers c
JOIN orders o  ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.state
ORDER BY revenue DESC;


-- ── 10. Cohort Retention — Do Early Customers Keep Buying? ───
-- Compare order counts for customers who joined in different quarters
SELECT
    CASE
        WHEN strftime('%m', joined_date) IN ('01','02','03') THEN strftime('%Y', joined_date) || ' Q1'
        WHEN strftime('%m', joined_date) IN ('04','05','06') THEN strftime('%Y', joined_date) || ' Q2'
        WHEN strftime('%m', joined_date) IN ('07','08','09') THEN strftime('%Y', joined_date) || ' Q3'
        ELSE strftime('%Y', joined_date) || ' Q4'
    END AS cohort,
    COUNT(DISTINCT c.customer_id)        AS customers,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    ROUND(COUNT(DISTINCT o.order_id) * 1.0 /
          COUNT(DISTINCT c.customer_id), 2) AS orders_per_customer
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY cohort
ORDER BY cohort;
