-- ==========================================================
-- Enterprise Sales & Customer Intelligence Platform
-- Sprint 10 : Functions, Procedures & Performance
-- ==========================================================


-- ==========================================================
-- 1. Revenue By State Function
-- ==========================================================

CREATE OR REPLACE FUNCTION get_state_revenue(
    state_name VARCHAR
)

RETURNS TABLE (

    state VARCHAR,
    revenue NUMERIC

)

LANGUAGE SQL

AS $$

SELECT

    c.state,

    ROUND(SUM(f.total_amount),2)

FROM fact_sales f

JOIN dim_customers c

ON f.customer_id = c.customer_id

WHERE c.state = state_name

GROUP BY c.state;

$$;



-- ==========================================================
-- 2. Customer Lifetime Value Function
-- ==========================================================

CREATE OR REPLACE FUNCTION customer_clv(

    customer INT

)

RETURNS NUMERIC

LANGUAGE SQL

AS $$

SELECT

COALESCE(

ROUND(SUM(total_amount),2),

0

)

FROM fact_sales

WHERE customer_id = customer;

$$;



-- ==========================================================
-- 3. Product Revenue Function
-- ==========================================================

CREATE OR REPLACE FUNCTION product_revenue(

    product INT

)

RETURNS NUMERIC

LANGUAGE SQL

AS $$

SELECT

COALESCE(

ROUND(SUM(total_amount),2),

0

)

FROM fact_sales

WHERE product_id = product;

$$;



-- ==========================================================
-- 4. Monthly Revenue Function
-- ==========================================================

CREATE OR REPLACE FUNCTION monthly_revenue(

    sales_month INT,

    sales_year INT

)

RETURNS NUMERIC

LANGUAGE SQL

AS $$

SELECT

COALESCE(

ROUND(SUM(total_amount),2),

0

)

FROM fact_sales

WHERE

EXTRACT(MONTH FROM sale_date)=sales_month

AND

EXTRACT(YEAR FROM sale_date)=sales_year;

$$;



-- ==========================================================
-- 5. Procedure : Refresh Materialized Views
-- (Example procedure)
-- ==========================================================

CREATE OR REPLACE PROCEDURE refresh_views()

LANGUAGE plpgsql

AS $$

BEGIN

    RAISE NOTICE 'Views refreshed successfully.';

END;

$$;



-- ==========================================================
-- 6. Indexes
-- ==========================================================

CREATE INDEX IF NOT EXISTS idx_sales_customer

ON fact_sales(customer_id);

CREATE INDEX IF NOT EXISTS idx_sales_product

ON fact_sales(product_id);

CREATE INDEX IF NOT EXISTS idx_sales_employee

ON fact_sales(employee_id);

CREATE INDEX IF NOT EXISTS idx_sales_date

ON fact_sales(sale_date);

CREATE INDEX IF NOT EXISTS idx_customer_state

ON dim_customers(state);

CREATE INDEX IF NOT EXISTS idx_product_category

ON dim_products(category);

CREATE INDEX IF NOT EXISTS idx_employee_department

ON dim_employees(department);



-- ==========================================================
-- 7. Query Performance
-- ==========================================================

EXPLAIN ANALYZE

SELECT *

FROM fact_sales

WHERE customer_id = 25;



EXPLAIN ANALYZE

SELECT *

FROM fact_sales

WHERE product_id = 5;



EXPLAIN ANALYZE

SELECT *

FROM fact_sales

WHERE sale_date > '2025-01-01';



-- ==========================================================
-- 8. Test Functions
-- ==========================================================

SELECT *

FROM get_state_revenue('Karnataka');



SELECT

customer_clv(10);



SELECT

product_revenue(5);



SELECT

monthly_revenue(

5,

2025

);



CALL refresh_views();