 -- ===========================================
-- ADVANCED SQL ANALYTICS
-- Enterprise Sales & Customer Intelligence
-- ===========================================

-- ===========================================
-- 1. Monthly Revenue Trend
-- ===========================================

SELECT

    DATE_TRUNC('month', sale_date) AS month,

    ROUND(SUM(total_amount),2) AS revenue

FROM fact_sales

GROUP BY month

ORDER BY month;


-- ===========================================
-- 2. Monthly Profit
-- ===========================================

SELECT

    DATE_TRUNC('month', sale_date) AS month,

    ROUND(SUM(profit),2) AS profit

FROM fact_sales

GROUP BY month

ORDER BY month;


-- ===========================================
-- 3. Top 10 Customers
-- ===========================================

SELECT

    c.customer_name,

    COUNT(f.sale_id) AS total_orders,

    ROUND(SUM(f.total_amount),2) AS revenue

FROM fact_sales f

JOIN dim_customers c
ON f.customer_id = c.customer_id

GROUP BY c.customer_name

ORDER BY revenue DESC

LIMIT 10;


-- ===========================================
-- 4. Customer Lifetime Value (CLV)
-- ===========================================

SELECT

    c.customer_id,

    c.customer_name,

    COUNT(f.sale_id) AS total_orders,

    ROUND(SUM(f.total_amount),2) AS lifetime_value

FROM dim_customers c

JOIN fact_sales f
ON c.customer_id = f.customer_id

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY lifetime_value DESC;


-- ===========================================
-- 5. Average Discount by Brand
-- ===========================================

SELECT

    p.brand,

    ROUND(AVG(f.discount_percent),2) AS average_discount

FROM fact_sales f

JOIN dim_products p
ON f.product_id = p.product_id

GROUP BY p.brand

ORDER BY average_discount DESC;


-- ===========================================
-- 6. Revenue by Payment Method
-- ===========================================

SELECT

    payment_method,

    ROUND(SUM(total_amount),2) AS revenue,

    COUNT(*) AS total_orders

FROM fact_sales

GROUP BY payment_method

ORDER BY revenue DESC;


-- ===========================================
-- 7. Order Status Distribution
-- ===========================================

SELECT

    order_status,

    COUNT(*) AS total_orders

FROM fact_sales

GROUP BY order_status

ORDER BY total_orders DESC;


-- ===========================================
-- 8. Top 10 Most Profitable Products
-- ===========================================

SELECT

    p.product_name,

    ROUND(SUM(f.profit),2) AS total_profit

FROM fact_sales f

JOIN dim_products p
ON f.product_id = p.product_id

GROUP BY p.product_name

ORDER BY total_profit DESC

LIMIT 10;


-- ===========================================
-- 9. Monthly Revenue Growth (Window Function)
-- ===========================================

WITH monthly_sales AS (

    SELECT

        DATE_TRUNC('month', sale_date) AS month,

        SUM(total_amount) AS revenue

    FROM fact_sales

    GROUP BY month

)

SELECT

    month,

    ROUND(revenue,2) AS revenue,

    ROUND(
        LAG(revenue)
        OVER(ORDER BY month),
        2
    ) AS previous_month,

    ROUND(

        (
            revenue -
            LAG(revenue)
            OVER(ORDER BY month)

        )

        /

        NULLIF(

            LAG(revenue)
            OVER(ORDER BY month),

            0

        )

        *100,

        2

    ) AS growth_percentage

FROM monthly_sales;