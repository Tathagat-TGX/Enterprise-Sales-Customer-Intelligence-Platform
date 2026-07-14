DROP TABLE IF EXISTS fact_sales CASCADE;
DROP TABLE IF EXISTS dim_customers CASCADE;
DROP TABLE IF EXISTS dim_products CASCADE;
DROP TABLE IF EXISTS dim_employees CASCADE;

CREATE TABLE dim_customers (

    customer_id INT PRIMARY KEY,

    customer_name VARCHAR(100),

    gender VARCHAR(10),

    age INT,

    city VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(50),

    signup_date DATE

);

CREATE TABLE dim_products (

    product_id INT PRIMARY KEY,

    product_name VARCHAR(150),

    category VARCHAR(100),

    brand VARCHAR(100),

    unit_price NUMERIC(10,2)

);

CREATE TABLE dim_employees (

    employee_id INT PRIMARY KEY,

    employee_name VARCHAR(100),

    gender VARCHAR(10),

    department VARCHAR(100),

    designation VARCHAR(100),

    salary NUMERIC(10,2),

    city VARCHAR(100),

    state VARCHAR(100),

    joining_date DATE

);

CREATE TABLE fact_sales (

    sale_id INT PRIMARY KEY,

    customer_id INT,

    product_id INT,

    employee_id INT,

    quantity INT,

    unit_price NUMERIC(10,2),

    discount_percent NUMERIC(5,2),

    discount_amount NUMERIC(10,2),

    total_amount NUMERIC(10,2),

    average_selling_price NUMERIC(10,2),

    profit NUMERIC(10,2),

    payment_method VARCHAR(50),

    order_status VARCHAR(50),

    sale_date DATE,

    FOREIGN KEY (customer_id)
        REFERENCES dim_customers(customer_id),

    FOREIGN KEY (product_id)
        REFERENCES dim_products(product_id),

    FOREIGN KEY (employee_id)
        REFERENCES dim_employees(employee_id)

);