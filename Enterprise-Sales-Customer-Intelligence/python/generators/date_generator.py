import pandas as pd

from datetime import datetime


class DateGenerator:

    def __init__(

        self,

        start="2023-01-01",

        end="2026-12-31"

    ):

        self.start = start
        self.end = end

    def generate_dates(self):

        dates = pd.date_range(

            start=self.start,

            end=self.end,

            freq="D"

        )

        df = pd.DataFrame()

        df["date"] = dates

        df["date_id"] = df["date"].dt.strftime("%Y%m%d").astype(int)

        df["year"] = df["date"].dt.year

        df["quarter"] = df["date"].dt.quarter

        df["month"] = df["date"].dt.month

        df["month_name"] = df["date"].dt.month_name()

        df["week"] = df["date"].dt.isocalendar().week

        df["day"] = df["date"].dt.day

        df["day_name"] = df["date"].dt.day_name()

        df["is_weekend"] = df["date"].dt.weekday >= 5

        return df