-- ==========================================================
-- DATA QUALITY CHECKS
-- Enterprise Sales & Customer Intelligence
-- ==========================================================

------------------------------------------------------------
-- 1. Duplicate Customers
------------------------------------------------------------

SELECT
customer_id,
COUNT(*) AS duplicate_count
FROM dim_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


------------------------------------------------------------
-- 2. Duplicate Products
------------------------------------------------------------

SELECT
product_id,
COUNT(*) AS duplicate_count
FROM dim_products
GROUP BY product_id
HAVING COUNT(*) > 1;


------------------------------------------------------------
-- 3. Duplicate Employees
------------------------------------------------------------

SELECT
employee_id,
COUNT(*) AS duplicate_count
FROM dim_employees
GROUP BY employee_id
HAVING COUNT(*) > 1;


------------------------------------------------------------
-- 4. Duplicate Sales
------------------------------------------------------------

SELECT
sale_id,
COUNT(*) AS duplicate_count
FROM fact_sales
GROUP BY sale_id
HAVING COUNT(*) > 1;


------------------------------------------------------------
-- 5. Invalid Customer IDs
------------------------------------------------------------

SELECT
f.sale_id,
f.customer_id
FROM fact_sales f
LEFT JOIN dim_customers c
ON f.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


------------------------------------------------------------
-- 6. Invalid Product IDs
------------------------------------------------------------

SELECT
f.sale_id,
f.product_id
FROM fact_sales f
LEFT JOIN dim_products p
ON f.product_id = p.product_id
WHERE p.product_id IS NULL;


------------------------------------------------------------
-- 7. Invalid Employee IDs
------------------------------------------------------------

SELECT
f.sale_id,
f.employee_id
FROM fact_sales f
LEFT JOIN dim_employees e
ON f.employee_id = e.employee_id
WHERE e.employee_id IS NULL;


------------------------------------------------------------
-- 8. Invalid Date IDs
------------------------------------------------------------

SELECT
f.sale_id,
f.date_id
FROM fact_sales f
LEFT JOIN dim_dates d
ON f.date_id = d.date_id
WHERE d.date_id IS NULL;


------------------------------------------------------------
-- 9. Negative Profit
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE profit < 0;


------------------------------------------------------------
-- 10. Invalid Quantity
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE quantity <= 0;


------------------------------------------------------------
-- 11. Invalid Discount
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE discount_percent < 0
OR discount_percent > 100;


------------------------------------------------------------
-- 12. Negative Revenue
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE total_amount <= 0;


------------------------------------------------------------
-- 13. Missing Payment Method
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE payment_method IS NULL;


------------------------------------------------------------
-- 14. Missing Order Status
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE order_status IS NULL;


------------------------------------------------------------
-- 15. Future Sales
------------------------------------------------------------

SELECT
*
FROM fact_sales
WHERE sale_date > CURRENT_DATE;


------------------------------------------------------------
-- 16. Revenue Validation
------------------------------------------------------------

SELECT

ROUND(SUM(total_amount),2) AS total_revenue,

ROUND(SUM(profit),2) AS total_profit,

COUNT(*) AS total_orders

FROM fact_sales;


------------------------------------------------------------
-- 17. Customer Count
------------------------------------------------------------

SELECT COUNT(*)
AS total_customers

FROM dim_customers;


------------------------------------------------------------
-- 18. Product Count
------------------------------------------------------------

SELECT COUNT(*)
AS total_products

FROM dim_products;


------------------------------------------------------------
-- 19. Employee Count
------------------------------------------------------------

SELECT COUNT(*)
AS total_employees

FROM dim_employees;


------------------------------------------------------------
-- 20. Date Count
------------------------------------------------------------

SELECT COUNT(*)
AS total_dates

FROM dim_dates;