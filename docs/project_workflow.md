# Project Workflow

## Pipeline

```
Raw CSV Dataset
       │
       ▼
PostgreSQL Database
       │
       ├── Database Setup          (01_database_setup.sql)
       ├── Data Validation         (02_data_validation.sql)
       ├── Data Cleaning           (03_data_cleaning.sql)
       ├── Business Analysis       (04_business_analysis.sql)
       ├── Customer Segmentation   (05_customer_segmentation.sql)
       ├── KPI Calculation         (06_kpi_queries.sql)
       ├── Views                   (07_views.sql)
       └── Final Reporting         (08_final_reporting.sql)
       │
       ▼
Python (Pandas, Matplotlib)
       │
       ├── Data Cleaning           (01_data_cleaning.ipynb)
       ├── EDA                     (02_exploratory_data_analysis.ipynb)
       ├── Feature Analysis        (03_feature_analysis.ipynb)
       └── Business Insights       (04_business_insights.ipynb)
       │
       ▼
Power BI Dashboard
       │
       ├── Executive summary page
       ├── KPI cards
       ├── Churn analysis
       ├── Revenue analysis
       ├── Customer segmentation
       └── Slicers / filters
       │
       ▼
Markdown Report (reports/executive_summary.md)
       │
       ▼
GitHub Portfolio
```

## What each tool does

**PostgreSQL** — stores the data and holds the official KPI logic. Everything else should match these numbers.

**Python** — EDA, visual checks, deeper cuts on churn drivers. No ML in this project.

**Power BI** — interactive dashboard for stakeholders. Connects to PostgreSQL views or the cleaned CSV.

## Run order

**PostgreSQL path (Option A):** Run `python scripts/setup_postgres.py` once — all SQL scripts run automatically inside the script.

**Python-only path (Option C):** Run `python scripts/export_clean_csv.py` — no SQL needed for cleaning.

Then:
1. Run Python notebooks 01 → 04
2. Build Power BI on the cleaned CSV
3. Final report is in `reports/executive_summary.md`

## Known data issue

`TotalCharges` has blank values for some new customers. Handled in `03_data_cleaning.sql` by casting to numeric and leaving NULL where blank.
