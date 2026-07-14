-- ==========================================================
-- Enterprise Sales & Customer Intelligence Platform
-- Sprint 8 : SQL Interview Queries
-- Author : Tathagat Gupta
-- ==========================================================


-- ==========================================================
-- 1. Product Ranking by Revenue (RANK)
-- ==========================================================

SELECT
    p.product_name,
    ROUND(SUM(f.total_amount),2) AS revenue,
    RANK() OVER(
        ORDER BY SUM(f.total_amount) DESC
    ) AS product_rank
FROM fact_sales f
JOIN dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_name;



-- ==========================================================
-- 2. Product Ranking (DENSE_RANK)
-- ==========================================================

SELECT
    p.product_name,
    ROUND(SUM(f.total_amount),2) AS revenue,
    DENSE_RANK() OVER(
        ORDER BY SUM(f.total_amount) DESC
    ) AS dense_rank
FROM fact_sales f
JOIN dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_name;



-- ==========================================================
-- 3. Running Revenue (Window Function)
-- ==========================================================

SELECT
    sale_date,
    total_amount,

    SUM(total_amount)
    OVER(
        ORDER BY sale_date
    ) AS running_revenue

FROM fact_sales
ORDER BY sale_date;



-- ==========================================================
-- 4. Highest Revenue Customer in Each State
-- ==========================================================

WITH customer_revenue AS (

    SELECT

        c.state,

        c.customer_name,

        SUM(f.total_amount) AS revenue

    FROM fact_sales f

    JOIN dim_customers c

    ON f.customer_id = c.customer_id

    GROUP BY

        c.state,
        c.customer_name

)

SELECT

    state,

    customer_name,

    ROUND(revenue,2) AS revenue

FROM(

    SELECT

        *,

        ROW_NUMBER()

        OVER(

            PARTITION BY state

            ORDER BY revenue DESC

        ) AS rn

    FROM customer_revenue

) x

WHERE rn = 1;



-- ==========================================================
-- 5. Revenue Contribution by Category
-- ==========================================================

SELECT

    p.category,

    ROUND(SUM(f.total_amount),2) AS revenue,

    ROUND(

        SUM(f.total_amount)

        /

        SUM(SUM(f.total_amount))

        OVER()

        *100,

        2

    ) AS contribution_percent

FROM fact_sales f

JOIN dim_products p

ON f.product_id = p.product_id

GROUP BY p.category

ORDER BY revenue DESC;



-- ==========================================================
-- 6. Top 5 Employees by Revenue
-- ==========================================================

SELECT

    e.employee_name,

    ROUND(SUM(f.total_amount),2) AS revenue,

    ROW_NUMBER()

    OVER(

        ORDER BY SUM(f.total_amount) DESC

    ) AS employee_rank

FROM fact_sales f

JOIN dim_employees e

ON f.employee_id = e.employee_id

GROUP BY e.employee_name

LIMIT 5;



-- ==========================================================
-- 7. Monthly Profit Ranking
-- ==========================================================

SELECT

    DATE_TRUNC('month',sale_date) AS month,

    ROUND(SUM(profit),2) AS monthly_profit,

    RANK()

    OVER(

        ORDER BY SUM(profit) DESC

    ) AS month_rank

FROM fact_sales

GROUP BY month

ORDER BY month_rank;



-- ==========================================================
-- 8. Top Customers by Lifetime Value
-- ==========================================================

SELECT

    c.customer_id,

    c.customer_name,

    COUNT(f.sale_id) AS total_orders,

    ROUND(SUM(f.total_amount),2) AS lifetime_value,

    RANK()

    OVER(

        ORDER BY SUM(f.total_amount) DESC

    ) AS customer_rank

FROM fact_sales f

JOIN dim_customers c

ON f.customer_id = c.customer_id

GROUP BY

    c.customer_id,
    c.customer_name

LIMIT 10;



-- ==========================================================
-- 9. Average Order Value by Category
-- ==========================================================

SELECT

    p.category,

    ROUND(

        AVG(f.total_amount),

        2

    ) AS average_order_value

FROM fact_sales f

JOIN dim_products p

ON f.product_id = p.product_id

GROUP BY p.category

ORDER BY average_order_value DESC;



-- ==========================================================
-- 10. Monthly Sales Growth %
-- ==========================================================

WITH monthly_sales AS (

    SELECT

        DATE_TRUNC('month',sale_date) AS month,

        SUM(total_amount) AS revenue

    FROM fact_sales

    GROUP BY month

)

SELECT

    month,

    ROUND(revenue,2) AS revenue,

    ROUND(

        LAG(revenue)

        OVER(

            ORDER BY month

        ),

        2

    ) AS previous_month,

    ROUND(

        (

            revenue

            -

            LAG(revenue)

            OVER(

                ORDER BY month

            )

        )

        /

        NULLIF(

            LAG(revenue)

            OVER(

                ORDER BY month

            ),

            0

        )

        *100,

        2

    ) AS growth_percent

FROM monthly_sales;



-- ==========================================================
-- 11. Revenue by Payment Method
-- ==========================================================

SELECT

    payment_method,

    COUNT(*) AS total_orders,

    ROUND(SUM(total_amount),2) AS revenue

FROM fact_sales

GROUP BY payment_method

ORDER BY revenue DESC;



-- ==========================================================
-- 12. Order Status Analysis
-- ==========================================================

SELECT

    order_status,

    COUNT(*) AS total_orders,

    ROUND(SUM(total_amount),2) AS revenue

FROM fact_sales

GROUP BY order_status

ORDER BY revenue DESC;



-- ==========================================================
-- 13. Most Profitable Products
-- ==========================================================

SELECT

    p.product_name,

    ROUND(SUM(f.profit),2) AS total_profit

FROM fact_sales f

JOIN dim_products p

ON f.product_id = p.product_id

GROUP BY p.product_name

ORDER BY total_profit DESC

LIMIT 10;



-- ==========================================================
-- 14. Best Selling Categories
-- ==========================================================

SELECT

    p.category,

    SUM(f.quantity) AS units_sold,

    ROUND(SUM(f.total_amount),2) AS revenue

FROM fact_sales f

JOIN dim_products p

ON f.product_id = p.product_id

GROUP BY p.category

ORDER BY units_sold DESC;



-- ==========================================================
-- 15. Revenue & Profit by State
-- ==========================================================

SELECT

    c.state,

    ROUND(SUM(f.total_amount),2) AS revenue,

    ROUND(SUM(f.profit),2) AS profit

FROM fact_sales f

JOIN dim_customers c

ON f.customer_id = c.customer_id

GROUP BY c.state

ORDER BY revenue DESC;