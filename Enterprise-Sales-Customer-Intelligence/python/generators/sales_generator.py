import random
import pandas as pd

from faker import Faker

from python.business_rules import (
    choose_payment,
    choose_order_status,
    get_discount,
    get_quantity,
    CATEGORY_WEIGHTS
)

fake = Faker("en_IN")


class SalesGenerator:

    def __init__(
        self,
        customers,
        products,
        employees,
        total_sales=10000
    ):

        self.total_sales = total_sales

        self.customer_records = customers.to_dict("records")
        self.product_records = products.to_dict("records")
        self.employee_records = employees.to_dict("records")

        self.product_weights = []

        for product in self.product_records:

            weight = CATEGORY_WEIGHTS.get(
                product["category"],
                10
            )

            self.product_weights.append(weight)

    def generate_sales(self):

        sales = []

        for sale_id in range(1, self.total_sales + 1):

            customer = random.choice(self.customer_records)

            employee = random.choice(self.employee_records)

            product = random.choices(
                self.product_records,
                weights=self.product_weights,
                k=1
            )[0]

            quantity = get_quantity(
                product["category"]
            )

            unit_price = product["unit_price"]

            # ----------------------------------
            # Dynamic Discount Logic
            # ----------------------------------

            base_discount = get_discount(
                product["brand"]
            )

            cost_price = unit_price * 0.75

            # Maximum discount that still keeps profit >= 0
            max_discount = int(
                (1 - (cost_price / unit_price)) * 100
            )

            discount = min(
                base_discount,
                max_discount
            )

            gross = quantity * unit_price

            discount_amount = gross * discount / 100

            total = gross - discount_amount

            average_selling_price = round(
                total / quantity,
                2
            )

            profit = round(
                total - (cost_price * quantity),
                2
            )

            # ----------------------------------
            # Date Dimension
            # ----------------------------------

            sale_date = fake.date_between(
                start_date="-3y",
                end_date="today"
            )

            date_id = int(
                sale_date.strftime("%Y%m%d")
            )

            sales.append({

                "sale_id": sale_id,

                "customer_id": customer["customer_id"],

                "product_id": product["product_id"],

                "employee_id": employee["employee_id"],

                "date_id": date_id,

                "quantity": quantity,

                "unit_price": unit_price,

                "discount_percent": discount,

                "discount_amount": round(discount_amount, 2),

                "total_amount": round(total, 2),

                "average_selling_price": average_selling_price,

                "profit": profit,

                "payment_method": choose_payment(),

                "order_status": choose_order_status(),

                "sale_date": sale_date

            })

        return pd.DataFrame(sales)