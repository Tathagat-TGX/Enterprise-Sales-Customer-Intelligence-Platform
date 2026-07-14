from python.extract import extract
from python.transform import transform
from python.load import load


def main():

    customers, products, employees, sales, dates = extract()

    customers, products, employees, sales, dates = transform(
        customers,
        products,
        employees,
        sales,
        dates
    )

    load(
        customers,
        products,
        employees,
        sales,
        dates
    )


if __name__ == "__main__":
    main()