-- 04_business_analysis.sql
-- Churn breakdown by key dimensions

-- Overall summary
SELECT
    COUNT(*) AS total_customers,
    SUM(is_churned) AS churned,
    COUNT(*) - SUM(is_churned) AS active,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(monthlycharges), 2) AS total_monthly_revenue,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN monthlycharges ELSE 0 END), 2) AS revenue_lost
FROM customer_churn_clean;

-- Churn by contract type
SELECT
    contract,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY contract
ORDER BY churn_rate_pct DESC;

-- Churn by internet service
SELECT
    internetservice,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge
FROM customer_churn_clean
GROUP BY internetservice
ORDER BY churn_rate_pct DESC;

-- Churn by payment method
SELECT
    paymentmethod,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY paymentmethod
ORDER BY churn_rate_pct DESC;

-- Churn by tenure band
SELECT
    tenure_band,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY tenure_band
ORDER BY tenure_band;

-- Churn by senior citizen
SELECT
    seniorcitizen,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY seniorcitizen;

-- Avg tenure and charges: churned vs active
SELECT
    churn,
    ROUND(AVG(tenure), 1) AS avg_tenure_months,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge,
    ROUND(AVG(totalcharges), 2) AS avg_total_charge
FROM customer_churn_clean
GROUP BY churn;
