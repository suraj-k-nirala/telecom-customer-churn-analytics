"""
Build cleaned_customer_churn.csv without PostgreSQL.
Same logic as sql/03_data_cleaning.sql
"""

from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW  = ROOT / "data" / "raw" / "telco_customer_churn.csv"
OUT  = ROOT / "data" / "processed" / "cleaned_customer_churn.csv"


def main() -> None:
    df = pd.read_csv(RAW)

    # Fix TotalCharges — blank strings to NaN
    df["TotalCharges"] = pd.to_numeric(df["TotalCharges"], errors="coerce")

    # Add binary churn flag
    df["is_churned"] = (df["Churn"] == "Yes").astype(int)

    # Add tenure band — same labels as sql/03_data_cleaning.sql
    bins   = [0, 12, 24, 48, 60, float("inf")]
    labels = ["0-1 Year", "1-2 Years", "2-4 Years", "4-5 Years", "5+ Years"]
    df["tenure_band"] = pd.cut(
        df["tenure"], bins=bins, labels=labels, include_lowest=True
    ).astype(str)

    OUT.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(OUT, index=False)

    churn_rate = df["is_churned"].mean() * 100
    print(f"Rows      : {len(df)}")
    print(f"Churn rate: {churn_rate:.2f}%")
    print(f"Saved     : {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
