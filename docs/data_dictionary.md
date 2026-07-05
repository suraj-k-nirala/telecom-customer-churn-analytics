# Data Dictionary

## Overview

| Field | Value |
|-------|-------|
| Source | IBM Telco Customer Churn (public dataset) |
| Rows | 7,043 |
| Columns | 21 |
| Primary key | customerID |
| Target | Churn (Yes / No) |

## Columns

| Column | Type | Description |
|--------|------|-------------|
| customerID | String | Unique customer identifier |
| gender | String | Male / Female |
| SeniorCitizen | Integer | 1 if age 65+, else 0 |
| Partner | String | Yes / No |
| Dependents | String | Yes / No |
| tenure | Integer | Months with the company |
| PhoneService | String | Yes / No |
| MultipleLines | String | Yes / No / No phone service |
| InternetService | String | DSL / Fiber optic / No |
| OnlineSecurity | String | Yes / No / No internet service |
| OnlineBackup | String | Yes / No / No internet service |
| DeviceProtection | String | Yes / No / No internet service |
| TechSupport | String | Yes / No / No internet service |
| StreamingTV | String | Yes / No / No internet service |
| StreamingMovies | String | Yes / No / No internet service |
| Contract | String | Month-to-month / One year / Two year |
| PaperlessBilling | String | Yes / No |
| PaymentMethod | String | Electronic check, Mailed check, Bank transfer (automatic), Credit card (automatic) |
| MonthlyCharges | Decimal | Current monthly bill |
| TotalCharges | Decimal | Total amount charged (can be blank for new customers) |
| Churn | String | Yes = left, No = still active |

## Derived fields (in customer_churn_clean)

| Column | Description |
|--------|-------------|
| is_churned | 1 if Churn = Yes, else 0 |
| tenure_band | 0-6 months, 7-12 months, 13-24 months, 25+ months |

## Data quality notes

- Blank `TotalCharges` shows up mostly when tenure is low (new sign-ups)
- No duplicate customerIDs expected
- `TotalCharges` imported as text in raw table, converted in cleaning step
