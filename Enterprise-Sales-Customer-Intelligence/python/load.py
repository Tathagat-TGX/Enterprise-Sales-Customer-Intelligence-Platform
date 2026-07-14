from sqlalchemy import text
from python.database import engine


def load(
    customers,
    products,
    employees,
    sales,
    dates
):

    # =========================================
    # Remove old data but keep table structure
    # =========================================

    with engine.begin() as conn:

        conn.execute(text("TRUNCATE TABLE fact_sales RESTART IDENTITY CASCADE;"))

        conn.execute(text("TRUNCATE TABLE dim_customers RESTART IDENTITY CASCADE;"))

        conn.execute(text("TRUNCATE TABLE dim_products RESTART IDENTITY CASCADE;"))

        conn.execute(text("TRUNCATE TABLE dim_employees RESTART IDENTITY CASCADE;"))

        conn.execute(text("TRUNCATE TABLE dim_dates RESTART IDENTITY CASCADE;"))

    # =========================================
    # Load Dimension Tables
    # =========================================

    customers.to_sql(
        "dim_customers",
        engine,
        if_exists="append",
        index=False
    )

    products.to_sql(
        "dim_products",
        engine,
        if_exists="append",
        index=False
    )

    employees.to_sql(
        "dim_employees",
        engine,
        if_exists="append",
        index=False
    )

    dates.to_sql(
        "dim_dates",
        engine,
        if_exists="append",
        index=False
    )

    # =========================================
    # Load Fact Table
    # =========================================

    sales.to_sql(
        "fact_sales",
        engine,
        if_exists="append",
        index=False
    )

    print("✅ Data Loaded Successfully!")