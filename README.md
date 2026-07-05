# Telecom Customer Churn Analytics

End-to-end customer churn analysis for TeleConnect Communications — a telecom company losing customers at an above-average rate. This project identifies **why customers leave**, which segments are most at risk, and quantifies the **revenue impact** using SQL, Python, and Power BI.

---

## Business Problem

TeleConnect's retention team needed answers to three questions:

1. What is the current churn rate and how much monthly revenue is at risk?
2. Which customer segments churn the most — and why?
3. What actions can the team take to reduce churn?

Full problem statement: [`docs/business_problem.md`](docs/business_problem.md)

---

## Key Findings

| Metric | Value |
|--------|-------|
| Overall churn rate | **26.54%** |
| Churned customers | **1,869** of 7,043 |
| Monthly revenue lost | **~$139,000** |
| Highest-risk segment | Month-to-month + Fiber optic + Electronic check |
| New customer churn (0–1 yr) | **~47%** |

Top churn drivers: **contract type → internet service → payment method → low tenure**

---

## Recommendations

| Finding | Action | Team |
|---------|--------|------|
| Month-to-month churn ~42% | Offer discount to switch to annual contract at month 2–3 | Retention |
| Fiber optic churn ~41% | Proactive support call in first 6 months | Product / CX |
| Electronic check churn ~45% | Incentivize switch to auto-payment | Billing |
| 0–1 year tenure churn ~47% | 90-day onboarding program for new customers | CRM |
| Add-ons cut churn significantly | Bundle security + support in base plan | Product |

If churn drops from 26.5% to 20%, estimated monthly revenue recovery: **$30,000+**

Full report: [`reports/executive_summary.md`](reports/executive_summary.md)

---

## Power BI Dashboard

4-page interactive dashboard connected live to PostgreSQL database.

### Page 1 — Executive Summary
![Executive Summary](powerbi/dashboard_screenshots/01_executive_summary.png)

### Page 2 — Churn Analysis
![Churn Analysis](powerbi/dashboard_screenshots/02_churn_analysis.png)

### Page 3 — Customer Segmentation
![Customer Segmentation](powerbi/dashboard_screenshots/03_customer_segmentation.png)

### Page 4 — Revenue Analysis
![Revenue Analysis](powerbi/dashboard_screenshots/04_revenue_analysis.png)

---

## Tools & Stack

| Layer | Tool |
|-------|------|
| Database | PostgreSQL 18 |
| DB Client | pgAdmin 4 |
| Data Analysis | Python — Pandas, Matplotlib |
| Dashboard | Power BI (live PostgreSQL connection) |
| Version Control | Git, GitHub |

---

## Dataset

**IBM Telco Customer Churn** — public dataset

| Field | Value |
|-------|-------|
| Rows | 7,043 customers |
| Columns | 21 original + 2 derived (`is_churned`, `tenure_band`) |
| Target | `Churn` (Yes / No) |
| Source | [Kaggle — IBM Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) |

Key fields: `tenure`, `Contract`, `InternetService`, `PaymentMethod`, `MonthlyCharges`, `TotalCharges`

Full column definitions: [`docs/data_dictionary.md`](docs/data_dictionary.md)

---

## Project Structure

```
telecom-customer-churn-analytics/
│
├── data/
│   ├── raw/                         # Original IBM Telco dataset (7,043 rows)
│   └── processed/                   # Cleaned CSV
│
├── sql/
│   ├── 01_database_setup.sql        # Create table, import CSV
│   ├── 02_data_validation.sql       # Row counts, nulls, duplicates
│   ├── 03_data_cleaning.sql         # Build customer_churn_clean table
│   ├── 04_business_analysis.sql     # Churn by contract, service, payment
│   ├── 05_customer_segmentation.sql # High-risk segments, revenue at risk
│   ├── 06_kpi_queries.sql           # Core KPIs
│   ├── 07_views.sql                 # Views for Power BI
│   └── 08_final_reporting.sql       # Executive reporting queries
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb               # Load, clean, validate
│   ├── 02_exploratory_data_analysis.ipynb   # Distributions, revenue, stats
│   ├── 03_feature_analysis.ipynb            # Churn drivers, charts
│   └── 04_business_insights.ipynb           # Findings + recommendations
│
├── powerbi/
│   ├── Telecom_Customer_Churn_Analytics.pbix
│   └── dashboard_screenshots/
│
├── images/                          # Chart exports from Python notebooks
├── reports/
│   └── executive_summary.md         # Full findings + recommendations
│
├── docs/
│   ├── business_problem.md
│   ├── data_dictionary.md
│   ├── dashboard_documentation.md   # DAX measures, page layout, connection guide
│   └── project_workflow.md
│
├── scripts/
│   ├── setup_postgres.py            # One-command PostgreSQL setup
│   └── export_clean_csv.py          # Generate cleaned CSV without PostgreSQL
│
├── requirements.txt
└── README.md
```

---

## How to Run

### Step 1 — PostgreSQL Setup

**Option A — Automated (recommended)**

Create a `.env` file in the project root (copy from `.env.example`) and fill in your password:

```
PGPASSWORD=your_postgres_password
```

Then run:

```powershell
python scripts/setup_postgres.py
```

This creates `telecom_customer_churn_db`, imports the raw CSV, and runs all 8 SQL scripts automatically.

**Option B — Manual in pgAdmin**

Create database `telecom_customer_churn_db`, import the raw CSV into `customer_churn` table, then run SQL scripts 01 → 08 in order.

**Option C — Python only (no PostgreSQL)**

```bash
python scripts/export_clean_csv.py
```

Generates `data/processed/cleaned_customer_churn.csv` using the same cleaning logic as SQL.

### Step 2 — Python Notebooks

```bash
pip install -r requirements.txt
jupyter notebook
```

Run notebooks in order: `01 → 02 → 03 → 04`. Charts save automatically to `images/`.

### Step 3 — Power BI Dashboard

Open `powerbi/Telecom_Customer_Churn_Analytics.pbix`

Connect to PostgreSQL: `localhost` → `telecom_customer_churn_db` → import `vw_customer_detail` view.

Full setup guide with DAX measures: [`docs/dashboard_documentation.md`](docs/dashboard_documentation.md)

---

## Project Status

- [x] SQL scripts — 8 scripts from setup to final reporting
- [x] Python notebooks — cleaning, EDA, feature analysis, business insights
- [x] Chart images — saved in `images/`
- [x] Executive summary report
- [x] Power BI dashboard — 4 pages, live PostgreSQL connection
- [x] Dashboard screenshots

---

## Author

**Suraj**  
Data Analytics Portfolio Project
