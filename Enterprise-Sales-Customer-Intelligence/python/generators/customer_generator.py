from faker import Faker
import pandas as pd
import random
from datetime import date

from python.config import INDIA_LOCATIONS


class CustomerGenerator:

    def __init__(self, total_customers=100):
        self.fake = Faker("en_IN")
        self.total_customers = total_customers
        self.today = date.today()

    def generate_customers(self):

        customers = []

        for customer_id in range(1, self.total_customers + 1):

            gender = random.choice(["Male", "Female"])

            if gender == "Male":
                customer_name = self.fake.name_male()
            else:
                customer_name = self.fake.name_female()

            state = random.choice(list(INDIA_LOCATIONS.keys()))
            city = random.choice(INDIA_LOCATIONS[state])

            customers.append({

                "customer_id": customer_id,
                "customer_name": customer_name,
                "gender": gender,
                "age": random.randint(18, 70),
                "city": city,
                "state": state,
                "country": "India",
                "signup_date": self.fake.date_between(
                    start_date="-5y",
                    end_date=self.today
                )

            })

        return pd.DataFrame(customers)