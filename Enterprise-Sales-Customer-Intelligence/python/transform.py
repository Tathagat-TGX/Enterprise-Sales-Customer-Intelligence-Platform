def transform(
    customers,
    products,
    employees,
    sales,
    dates
):

    # Remove duplicate records
    customers.drop_duplicates(inplace=True)

    products.drop_duplicates(inplace=True)

    employees.drop_duplicates(inplace=True)

    sales.drop_duplicates(inplace=True)

    dates.drop_duplicates(inplace=True)

    return (

        customers,

        products,

        employees,

        sales,

        dates

    )