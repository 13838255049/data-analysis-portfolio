"""Validate the headline metrics used by the e-commerce portfolio case."""

from pathlib import Path

import pandas as pd


ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "04-ecommerce-customer-behavior" / "customer_shopping_behavior.csv"
AMOUNT = "Purchase Amount (USD)"


def main() -> None:
    df = pd.read_csv(DATA)

    assert df.shape == (3900, 18), f"Unexpected shape: {df.shape}"
    assert df["Customer ID"].duplicated().sum() == 0
    assert df["Review Rating"].isna().sum() == 37
    assert round(df[AMOUNT].sum(), 2) == 233081.00
    assert round(df[AMOUNT].mean(), 2) == 59.76

    category_revenue = df.groupby("Category")[AMOUNT].sum()
    assert category_revenue["Clothing"] == 104264
    assert category_revenue["Accessories"] == 74200

    gender_revenue = df.groupby("Gender")[AMOUNT].sum()
    assert gender_revenue["Male"] == 157890
    assert gender_revenue["Female"] == 75191

    subscription = df.groupby("Subscription Status")[AMOUNT].agg(["count", "mean", "sum"])
    assert subscription.loc["Yes", "count"] == 1053
    assert subscription.loc["No", "count"] == 2847
    assert round(subscription.loc["No", "mean"], 2) == 59.87
    assert round(subscription.loc["Yes", "mean"], 2) == 59.49

    print("All customer behavior metrics passed.")
    print(f"Rows: {len(df):,}")
    print(f"Revenue: ${df[AMOUNT].sum():,.2f}")
    print(f"Average spend: ${df[AMOUNT].mean():.2f}")
    print(category_revenue.sort_values(ascending=False).to_string())


if __name__ == "__main__":
    main()
