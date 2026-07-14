import pandas as pd

from python.config import PRODUCT_CATALOG


class ProductGenerator:

    def generate_products(self):

        products = []

        product_id = 1

        for category, brands in PRODUCT_CATALOG.items():

            for brand, items in brands.items():

                for product_name, price in items:

                    products.append({

                        "product_id": product_id,
                        "product_name": product_name,
                        "category": category,
                        "brand": brand,
                        "unit_price": price

                    })

                    product_id += 1

        return pd.DataFrame(products)