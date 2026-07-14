import pandas as pd


def extract():

    customers = pd.read_csv("data/raw/customers.csv")

    products = pd.read_csv("data/raw/products.csv")

    employees = pd.read_csv("data/raw/employees.csv")

    sales = pd.read_csv("data/raw/sales.csv")

    dates = pd.read_csv("data/raw/dates.csv")

    return customers, products, employees, sales, dates