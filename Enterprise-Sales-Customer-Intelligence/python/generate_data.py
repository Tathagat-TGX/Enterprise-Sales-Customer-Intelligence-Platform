import os

from python.generators.customer_generator import CustomerGenerator
from python.generators.product_generator import ProductGenerator
from python.generators.employee_generator import EmployeeGenerator
from python.generators.sales_generator import SalesGenerator
from python.generators.date_generator import DateGenerator

def main():

    # ---------------------------------
    # Create data folder
    # ---------------------------------
    os.makedirs("data/raw", exist_ok=True)

    # =================================
    # CUSTOMER DATA
    # =================================

    customer_generator = CustomerGenerator(total_customers=100)

    customers = customer_generator.generate_customers()

    customers.to_csv(
        "data/raw/customers.csv",
        index=False
    )

    print("\n======================================")
    print("First Five Customers")
    print("======================================\n")
    print(customers.head())

    print("\n✅ customers.csv created successfully!")

    # =================================
    # PRODUCT DATA
    # =================================

    product_generator = ProductGenerator()

    products = product_generator.generate_products()

    products.to_csv(
        "data/raw/products.csv",
        index=False
    )

    print("\n======================================")
    print("First Five Products")
    print("======================================\n")
    print(products.head())

    print("\n✅ products.csv created successfully!")

    # =================================
    # EMPLOYEE DATA
    # =================================

    employee_generator = EmployeeGenerator(
        total_employees=200
    )

    employees = employee_generator.generate_employees()

    employees.to_csv(
        "data/raw/employees.csv",
        index=False
    )

    print("\n======================================")
    print("First Five Employees")
    print("======================================\n")
    print(employees.head())

    print("\n✅ employees.csv created successfully!")

    # =================================
    # SALES DATA
    # =================================

    sales_generator = SalesGenerator(
        customers,
        products,
        employees,
        total_sales=10000
    )

    sales = sales_generator.generate_sales()

    sales.to_csv(
        "data/raw/sales.csv",
        index=False
    )

    print("\n======================================")
    print("First Five Sales")
    print("======================================\n")
    print(sales.head())

    print("\n✅ sales.csv created successfully!")

    print("\n🎉 Sprint 4 Completed Successfully!")


if __name__ == "__main__":
    main()

# =====================================
# DATE DIMENSION
# =====================================

date_generator = DateGenerator()

dates = date_generator.generate_dates()

dates.to_csv(

    "data/raw/dates.csv",

    index=False

)

print("\n======================================")
print("First Five Dates")
print("======================================\n")

print(dates.head())

print("\n✅ dates.csv created successfully!")