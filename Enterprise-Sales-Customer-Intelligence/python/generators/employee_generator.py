import random
import pandas as pd

from faker import Faker
from datetime import date

from python.config import INDIA_LOCATIONS
from python.config import EMPLOYEE_STRUCTURE

fake = Faker("en_IN")


class EmployeeGenerator:

    def __init__(self, total_employees=200):

        self.total_employees = total_employees
        self.today = date.today()

    def generate_employees(self):

        employees = []

        for employee_id in range(1, self.total_employees + 1):

            gender = random.choice(["Male", "Female"])

            if gender == "Male":
                employee_name = fake.name_male()
            else:
                employee_name = fake.name_female()

            department = random.choice(
                list(EMPLOYEE_STRUCTURE.keys())
            )

            designation = random.choice(
                list(EMPLOYEE_STRUCTURE[department].keys())
            )

            salary_range = EMPLOYEE_STRUCTURE[department][designation]

            salary = random.randint(
                salary_range[0],
                salary_range[1]
            )

            state = random.choice(
                list(INDIA_LOCATIONS.keys())
            )

            city = random.choice(
                INDIA_LOCATIONS[state]
            )

            joining_date = fake.date_between(
                start_date="-10y",
                end_date=self.today
            )

            employees.append({

                "employee_id": employee_id,

                "employee_name": employee_name,

                "gender": gender,

                "department": department,

                "designation": designation,

                "salary": salary,

                "city": city,

                "state": state,

                "joining_date": joining_date

            })

        return pd.DataFrame(employees)