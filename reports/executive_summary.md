# Executive Summary — Telecom Customer Churn Analysis

**Company:** TeleConnect Communications  
**Dataset:** IBM Telco Customer Churn (7,043 customers)  
**Prepared by:** Suraj  
**Tools:** PostgreSQL · Python (Pandas, Matplotlib) · Power BI

---

## The Business Problem

TeleConnect is losing customers at an above-average rate. Every churned customer represents lost monthly recurring revenue (MRR) and higher customer acquisition cost to replace them. This analysis identifies who is leaving, why they are leaving, and what actions can reduce churn.

---

## Headline KPIs

| Metric | Value |
|--------|-------|
| Total customers | 7,043 |
| Churned customers | 1,869 |
| Active customers | 5,174 |
| **Overall churn rate** | **26.54%** |
| Total monthly revenue | ~$456,000 |
| **Monthly revenue lost to churn** | **~$139,000** |
| Revenue at risk (%) | ~30.5% |
| Avg tenure — churned customers | ~18 months |
| Avg tenure — active customers | ~38 months |

---

## Top 5 Findings

### 1. Contract Type — The Biggest Driver

| Contract | Customers | Churn Rate |
|----------|-----------|------------|
| Month-to-month | 3,875 | ~42% |
| One year | 1,473 | ~11% |
| Two year | 1,695 | ~3% |

Month-to-month customers churn at **14x the rate** of two-year contract customers. This is the strongest single predictor of churn.

### 2. Fiber Optic Internet — High Value, High Risk

| Internet Service | Churn Rate | Avg Monthly Charge |
|-----------------|------------|--------------------|
| Fiber optic | ~41% | ~$91 |
| DSL | ~19% | ~$58 |
| No internet | ~7% | ~$21 |

Fiber customers pay more but churn more. The higher bill likely drives comparison shopping with competitors.

### 3. Electronic Check — Payment Method Risk

| Payment Method | Churn Rate |
|----------------|------------|
| Electronic check | ~45% |
| Mailed check | ~19% |
| Bank transfer (auto) | ~17% |
| Credit card (auto) | ~15% |

Electronic check customers are not on autopay — they make an active decision every billing cycle, making cancellation easy.

### 4. New Customers (0–1 Year) Are the Most Vulnerable

| Tenure Band | Churn Rate |
|-------------|------------|
| 0–1 Year | ~47% |
| 1–2 Years | ~35% |
| 2–4 Years | ~21% |
| 4–5 Years | ~13% |
| 5+ Years | ~8% |

Nearly half of new customers in the first year churn. There is no onboarding program to anchor them.

### 5. Add-on Services Reduce Churn Significantly

| Service | Churn (With) | Churn (Without) |
|---------|-------------|-----------------|
| Online Security | ~15% | ~42% |
| Tech Support | ~15% | ~41% |
| Online Backup | ~22% | ~40% |
| Device Protection | ~23% | ~39% |

Customers with protective add-ons are significantly less likely to leave. These services create product stickiness.

---

## Highest-Risk Segment

**Month-to-month + Fiber optic + Electronic check**

- ~400–500 customers in this group
- Churn rate significantly above company average
- Major contributor to monthly revenue loss

---

## Recommendations

| Priority | Action | Owner | Expected Impact |
|----------|--------|-------|-----------------|
| 🔴 High | Offer 10–15% discount to upgrade month-to-month customers to annual contract at month 2–3 | Retention team | Reduce MTM churn by ~10–15 pts |
| 🔴 High | Launch 90-day onboarding program for all new customers | CRM | Cut first-year churn by ~20% |
| 🟡 Medium | Incentivize electronic check customers to switch to autopay with $5–$10 bill credit | Billing team | Reduce payment-driven churn |
| 🟡 Medium | Proactive service quality check + tech support call for fiber customers in first 6 months | Product / CX | Address dissatisfaction before it leads to cancellation |
| 🟢 Low | Bundle OnlineSecurity + TechSupport into standard plans at low/no extra cost | Product | Increase stickiness across base |

---

## Revenue Recovery Potential

If the overall churn rate drops from **26.5% → 20%** through targeted retention actions:

- Customers saved per month: ~460
- Estimated monthly revenue recovered: ~**$30,000+**
- Annualized revenue protection: ~**$360,000+**

---

## Methodology

1. Raw CSV imported into PostgreSQL (`telecom_customer_churn_db`)
2. Data validated and cleaned (`customer_churn_clean` table)
3. KPIs, segments, and business analysis run via SQL (8 scripts)
4. Python notebooks used for EDA and visualization
5. Power BI dashboard built on cleaned CSV / SQL views

---

*This analysis is purely descriptive — no machine learning models were used. All findings are based on aggregated statistics from the IBM Telco Customer Churn public dataset.*
