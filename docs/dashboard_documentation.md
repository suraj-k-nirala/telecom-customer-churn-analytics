# Power BI Dashboard — Build Guide

**File to save:** `powerbi/Telecom_Customer_Churn_Analytics.pbix`

---

## Data Connection

1. Power BI Desktop open karo
2. **Get Data → PostgreSQL database**
3. Fill karo:
   - Server: `localhost`
   - Database: `telecom_customer_churn_db`
4. Credentials: Username `postgres`, Password aapka wala
5. Navigator mein ye select karo:
   - `vw_customer_detail` — main table for all visuals
   - `vw_kpi_summary` — headline numbers
   - `vw_churn_by_contract`
   - `vw_churn_by_payment`
   - `vw_churn_by_segment`
6. **Load** click karo

---

## DAX Measures

Model view mein jaao → New Measure. Ye sab banao:

```dax
Total Customers = COUNTROWS(vw_customer_detail)

Churned Customers =
CALCULATE(COUNTROWS(vw_customer_detail),
vw_customer_detail[churn] = "Yes")

Active Customers =
CALCULATE(COUNTROWS(vw_customer_detail),
vw_customer_detail[churn] = "No")

Churn Rate % =
DIVIDE([Churned Customers], [Total Customers], 0)

Total Monthly Revenue =
SUM(vw_customer_detail[monthlycharges])

Monthly Revenue Lost =
CALCULATE(SUM(vw_customer_detail[monthlycharges]),
vw_customer_detail[churn] = "Yes")

Avg Monthly Charge =
AVERAGE(vw_customer_detail[monthlycharges])

Avg Tenure =
AVERAGE(vw_customer_detail[tenure])
```

---

## Page 1 — Executive Summary

**Purpose:** Management ko ek nazar mein sab dikhao.

### KPI Cards (4)
| Measure | Card Title |
|---------|-----------|
| Total Customers | Total Customers |
| Churn Rate % | Churn Rate |
| Monthly Revenue Lost | Revenue at Risk |
| Churned Customers | Churned |

Format Churn Rate % as percentage — 2 decimal places.

### Donut Chart
- Legend: `churn`
- Values: `Total Customers`
- Colors: No = green (#2ecc71), Yes = red (#e74c3c)
- Title: "Active vs Churned Customers"

### Clustered Bar Chart
- X: `contract`
- Y: `Churn Rate %`
- Title: "Churn Rate by Contract Type"
- Sort descending by Churn Rate %

### Text Box
Add a text box with key insight:
> "26.54% of customers have churned, representing ~$139K in monthly revenue loss."

---

## Page 2 — Churn Analysis

**Purpose:** Drill into what drives churn.

### Bar Chart 1 — Contract
- X: `contract`
- Y: `Churn Rate %`
- Sort descending

### Bar Chart 2 — Internet Service
- X: `internetservice`
- Y: `Churn Rate %`
- Sort descending

### Bar Chart 3 — Payment Method
- X: `paymentmethod`
- Y: `Churn Rate %`
- Sort descending

### Bar Chart 4 — Tenure Band
- X: `tenure_band`
- Y: `Churn Rate %`
- Sort by tenure band order: 0-1 Year → 5+ Years

### Slicers (add on right side)
- `contract`
- `internetservice`
- `paymentmethod`

**Interview tip:** Slicers se interviewer khud filter kar sakta hai — ye Power BI ki strength hai.

---

## Page 3 — Customer Segmentation

**Purpose:** High-risk groups identify karo.

### Matrix Visual
- Rows: `contract`
- Columns: `internetservice`
- Values: `Churn Rate %`
- Conditional formatting on values — red high, green low

### Clustered Bar — Revenue at Risk
- X: `tenure_band`
- Y: `Monthly Revenue Lost`
- Title: "Monthly Revenue Lost by Tenure Band"

### Stacked Bar — Segment Breakdown
- X: `contract`
- Y: `Total Customers`
- Legend: `churn`
- Colors: No = green, Yes = red

### Slicers
- `tenure_band`
- `paymentmethod`

---

## Page 4 — Revenue Analysis

**Purpose:** Finance team ke liye revenue impact dikhao.

### KPI Cards (3)
- Total Monthly Revenue
- Monthly Revenue Lost
- Avg Monthly Charge

### Bar Chart — Revenue Lost by Contract
- X: `contract`
- Y: `Monthly Revenue Lost`

### Bar Chart — Revenue Lost by Internet Service
- X: `internetservice`
- Y: `Monthly Revenue Lost`

### Clustered Bar — Avg Charge: Churned vs Active
- X: `churn`
- Y: `Avg Monthly Charge`
- Colors: No = green, Yes = red
- Title: "Avg Monthly Charge: Active vs Churned"

### Card — Highest Risk Segment
Add a text box:
> "Highest risk: Month-to-month + Fiber optic + Electronic check
> Churn rate significantly above company average of 26.5%"

---

## Formatting — Sab Pages Pe Apply Karo

| Element | Setting |
|---------|---------|
| Background | White (#FFFFFF) |
| Font | Segoe UI |
| Churned color | Red (#e74c3c) |
| Active color | Green (#2ecc71) |
| Accent color | Blue (#2980b9) |
| Chart borders | Off |
| Grid lines | Light gray |

---

## Drill-Through Setup (Interview mein impress karta hai)

1. Page 3 pe jaao
2. Visualizations pane mein **Drill through** section mein `contract` add karo
3. Ab Page 2 ke kisi bhi bar pe right click → Drill through → Customer Segmentation

Interviewer is feature se impress hota hai.

---

## Save & Export

1. `Ctrl + S` → save as `powerbi/Telecom_Customer_Churn_Analytics.pbix`
2. Har page ka screenshot lo → save karo `powerbi/dashboard_screenshots/`
   - `01_executive_summary.png`
   - `02_churn_analysis.png`
   - `03_customer_segmentation.png`
   - `04_revenue_analysis.png`
3. Screenshots README mein add karo

---

## Interview Mein Kya Bolein

> "Maine PostgreSQL views ko Power BI se directly connect kiya — live data connection hai. Dashboard mein 4 pages hain: Executive Summary, Churn Analysis, Customer Segmentation, aur Revenue Analysis. Slicers se koi bhi contract type, internet service, ya payment method filter kar sakta hai. Key finding: month-to-month customers ka churn rate 42% hai jo company average 26.5% se kaafi zyada hai, aur isse ~$139K monthly revenue loss ho raha hai."
