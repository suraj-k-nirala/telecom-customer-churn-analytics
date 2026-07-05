"""
One-time PostgreSQL setup for the churn project.

Usage (PowerShell):
    python scripts/setup_postgres.py

Credentials are read from a .env file in the project root.
Copy .env.example to .env and fill in your values.

Optional env vars: PGHOST, PGPORT, PGUSER (default postgres)
"""

from __future__ import annotations

import os
import sys
from io import StringIO
from pathlib import Path

import pandas as pd
import psycopg2
from psycopg2.extensions import ISOLATION_LEVEL_AUTOCOMMIT

ROOT = Path(__file__).resolve().parents[1]
RAW_CSV = ROOT / "data" / "raw" / "telco_customer_churn.csv"
PROCESSED_CSV = ROOT / "data" / "processed" / "cleaned_customer_churn.csv"
SQL_DIR = ROOT / "sql"
DB_NAME = "telecom_customer_churn_db"

SQL_ORDER = [
    "01_database_setup.sql",
    "02_data_validation.sql",
    "03_data_cleaning.sql",
    "04_business_analysis.sql",
    "05_customer_segmentation.sql",
    "06_kpi_queries.sql",
    "07_views.sql",
    "08_final_reporting.sql",
]


def load_env() -> None:
    """Load .env file from project root if it exists."""
    env_file = ROOT / ".env"
    if not env_file.exists():
        return
    with open(env_file) as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            key, value = line.split("=", 1)
            os.environ.setdefault(key.strip(), value.strip())


def connect(dbname: str):
    password = os.getenv("PGPASSWORD")
    if not password:
        print("PGPASSWORD not set.")
        print("Option 1: Create a .env file in the project root (copy from .env.example)")
        print("Option 2: Set it manually:")
        print('  $env:PGPASSWORD = "your_password"')
        sys.exit(1)

    return psycopg2.connect(
        host=os.getenv("PGHOST", "localhost"),
        port=os.getenv("PGPORT", "5432"),
        user=os.getenv("PGUSER", "postgres"),
        password=password,
        dbname=dbname,
    )


def ensure_database():
    conn = connect("postgres")
    conn.set_isolation_level(ISOLATION_LEVEL_AUTOCOMMIT)
    with conn.cursor() as cur:
        cur.execute("SELECT 1 FROM pg_database WHERE datname = %s", (DB_NAME,))
        if cur.fetchone() is None:
            cur.execute(f'CREATE DATABASE "{DB_NAME}"')
            print(f"Created database: {DB_NAME}")
        else:
            print(f"Database already exists: {DB_NAME}")
    conn.close()


def parse_statements(sql_text: str) -> list[str]:
    statements = []
    buffer: list[str] = []

    for line in sql_text.splitlines():
        stripped = line.strip()
        if not stripped or stripped.startswith("--"):
            continue
        buffer.append(line)

    for chunk in "\n".join(buffer).split(";"):
        stmt = chunk.strip()
        if stmt:
            statements.append(stmt)
    return statements


def run_sql_file(conn, filename: str, skip_select_only: bool = False) -> None:
    path = SQL_DIR / filename
    statements = parse_statements(path.read_text(encoding="utf-8"))

    with conn.cursor() as cur:
        for stmt in statements:
            upper = stmt.upper()
            if "COPY CUSTOMER_CHURN" in upper:
                continue
            if skip_select_only and upper.startswith("SELECT"):
                continue
            cur.execute(stmt)
    conn.commit()
    print(f"Ran {filename}")


def import_csv(conn) -> None:
    df = pd.read_csv(RAW_CSV)
    if len(df) != 7043:
        print(f"Warning: expected 7043 rows, got {len(df)}")

    buffer = StringIO()
    df.to_csv(buffer, index=False, header=False)
    buffer.seek(0)

    # PostgreSQL stores unquoted column names as lowercase
    columns = ", ".join(c.lower() for c in df.columns)
    with conn.cursor() as cur:
        cur.execute("TRUNCATE customer_churn")
        cur.copy_expert(
            f"COPY customer_churn ({columns}) FROM STDIN WITH (FORMAT CSV)",
            buffer,
        )
    conn.commit()
    print(f"Imported {len(df)} rows into customer_churn")


def verify(conn) -> None:
    with conn.cursor() as cur:
        cur.execute("SELECT COUNT(*) FROM customer_churn")
        total = cur.fetchone()[0]
        cur.execute("SELECT COUNT(DISTINCT customerid) FROM customer_churn")
        unique = cur.fetchone()[0]
        cur.execute("SELECT COUNT(*) FROM customer_churn_clean")
        clean = cur.fetchone()[0]
        cur.execute("SELECT churn_rate_pct FROM vw_kpi_summary")
        churn_rate = cur.fetchone()[0]

    print("\nVerification")
    print(f"  customer_churn rows:       {total}")
    print(f"  unique customer IDs:       {unique}")
    print(f"  customer_churn_clean rows: {clean}")
    print(f"  churn rate (%):            {churn_rate}")


def export_clean_csv(conn) -> None:
    from sqlalchemy import create_engine
    import os
    user     = os.getenv("PGUSER", "postgres")
    password = os.getenv("PGPASSWORD")
    host     = os.getenv("PGHOST", "localhost")
    port     = os.getenv("PGPORT", "5432")
    engine   = create_engine(f"postgresql+psycopg2://{user}:{password}@{host}:{port}/{DB_NAME}")
    query    = "SELECT * FROM customer_churn_clean ORDER BY customerid"
    df       = pd.read_sql(query, engine)
    PROCESSED_CSV.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(PROCESSED_CSV, index=False)
    print(f"Exported {len(df)} rows to {PROCESSED_CSV.relative_to(ROOT)}")


def main() -> None:
    load_env()

    if not RAW_CSV.exists():
        print(f"Missing dataset: {RAW_CSV}")
        sys.exit(1)

    ensure_database()
    conn = connect(DB_NAME)

    try:
        run_sql_file(conn, "01_database_setup.sql", skip_select_only=True)
        import_csv(conn)

        for filename in SQL_ORDER[1:]:
            run_sql_file(conn, filename, skip_select_only=True)

        verify(conn)
        export_clean_csv(conn)
        print("\nPostgreSQL setup complete.")
    finally:
        conn.close()


if __name__ == "__main__":
    main()
