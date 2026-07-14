-- ===========================================
-- ENTERPRISE SALES & CUSTOMER INTELLIGENCE
-- BUSINESS ANALYTICS QUERIES
-- ===========================================

-- ===========================================
-- 1. Total Revenue
-- ===========================================

SELECT
    ROUND(SUM(total_amount), 2) AS total_revenue
FROM fact_sales;


-- ===========================================
-- 2. Total Profit
-- ===========================================

SELECT
    ROUND(SUM(profit), 2) AS total_profit
FROM fact_sales;


-- ===========================================
-- 3. Total Orders
-- ===========================================

SELECT
    COUNT(*) AS total_orders
FROM fact_sales;


-- ===========================================
-- 4. Average Order Value
-- ===========================================

SELECT
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM fact_sales;


-- ===========================================
-- 5. Revenue by Category
-- ===========================================

SELECT

    p.category,

    ROUND(SUM(f.total_amount),2) AS revenue

FROM fact_sales f

JOIN dim_products p
ON f.product_id = p.product_id

GROUP BY p.category

ORDER BY revenue DESC;


-- ===========================================
-- 6. Top 10 Products
-- ===========================================

SELECT

    p.product_name,

    ROUND(SUM(f.total_amount),2) AS revenue

FROM fact_sales f

JOIN dim_products p
ON f.product_id = p.product_id

GROUP BY p.product_name

ORDER BY revenue DESC

LIMIT 10;


-- ===========================================
-- 7. Revenue by State
-- ===========================================

SELECT

    c.state,

    ROUND(SUM(f.total_amount),2) AS revenue

FROM fact_sales f

JOIN dim_customers c
ON f.customer_id = c.customer_id

GROUP BY c.state

ORDER BY revenue DESC;


-- ===========================================
-- 8. Top 10 Employees
-- ===========================================

SELECT

    e.employee_name,

    ROUND(SUM(f.total_amount),2) AS revenue

FROM fact_sales f

JOIN dim_employees e
ON f.employee_id = e.employee_id

GROUP BY e.employee_name

ORDER BY revenue DESC

LIMIT 10;