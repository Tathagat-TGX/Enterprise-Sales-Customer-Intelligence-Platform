-- =====================================================
-- Enterprise Sales & Customer Intelligence
-- Sprint 9 - SQL Views
-- =====================================================

---------------------------------------------------------
-- View 1 : Monthly Revenue
---------------------------------------------------------

CREATE OR REPLACE VIEW vw_monthly_revenue AS

SELECT

    DATE_TRUNC('month', sale_date) AS month,

    ROUND(SUM(total_amount),2) AS revenue,

    ROUND(SUM(profit),2) AS profit,

    COUNT(*) AS total_orders

FROM fact_sales

GROUP BY month

ORDER BY month;

---------------------------------------------------------
-- View 2 : Product Performance
---------------------------------------------------------

CREATE OR REPLACE VIEW vw_product_performance AS

SELECT

    p.product_id,

    p.product_name,

    p.category,

    p.brand,

    SUM(f.quantity) AS quantity_sold,

    ROUND(SUM(f.total_amount),2) revenue,

    ROUND(SUM(f.profit),2) profit

FROM fact_sales f

JOIN dim_products p

ON f.product_id=p.product_id

GROUP BY

p.product_id,

p.product_name,

p.category,

p.brand;

---------------------------------------------------------
-- View 3 : Customer Summary
---------------------------------------------------------

CREATE OR REPLACE VIEW vw_customer_summary AS

SELECT

    c.customer_id,

    c.customer_name,

    c.city,

    c.state,

    COUNT(f.sale_id) total_orders,

    ROUND(SUM(f.total_amount),2) lifetime_value,

    ROUND(AVG(f.total_amount),2) average_order_value

FROM dim_customers c

JOIN fact_sales f

ON c.customer_id=f.customer_id

GROUP BY

c.customer_id,

c.customer_name,

c.city,

c.state;

---------------------------------------------------------
-- View 4 : Employee Performance
---------------------------------------------------------

CREATE OR REPLACE VIEW vw_employee_performance AS

SELECT

    e.employee_id,

    e.employee_name,

    e.department,

    COUNT(f.sale_id) orders_handled,

    ROUND(SUM(f.total_amount),2) revenue,

    ROUND(SUM(f.profit),2) profit

FROM fact_sales f

JOIN dim_employees e

ON f.employee_id=e.employee_id

GROUP BY

e.employee_id,

e.employee_name,

e.department;

---------------------------------------------------------
-- View 5 : State Performance
---------------------------------------------------------

CREATE OR REPLACE VIEW vw_state_performance AS

SELECT

    c.state,

    COUNT(f.sale_id) total_orders,

    ROUND(SUM(f.total_amount),2) revenue,

    ROUND(SUM(f.profit),2) profit

FROM fact_sales f

JOIN dim_customers c

ON f.customer_id=c.customer_id

GROUP BY c.state;