-- 08_final_reporting.sql
-- Final summary queries for executive reporting

-- Headline KPIs
SELECT * FROM vw_kpi_summary;

-- Churn by contract
SELECT * FROM vw_churn_by_contract ORDER BY churn_rate_pct DESC;

-- Churn by payment method
SELECT * FROM vw_churn_by_payment ORDER BY churn_rate_pct DESC;

-- Churn by tenure band
SELECT
    tenure_band,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN is_churned = 1 THEN monthlycharges ELSE 0 END), 2) AS revenue_lost
FROM customer_churn_clean
GROUP BY tenure_band
ORDER BY churn_rate_pct DESC;

-- Fiber vs DSL comparison
SELECT
    internetservice,
    COUNT(*) AS customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge
FROM customer_churn_clean
GROUP BY internetservice
ORDER BY churn_rate_pct DESC;

-- Highest risk segment
SELECT
    contract, internetservice, paymentmethod,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN is_churned = 1 THEN monthlycharges ELSE 0 END), 2) AS revenue_lost
FROM customer_churn_clean
WHERE contract = 'Month-to-month'
  AND internetservice = 'Fiber optic'
  AND paymentmethod = 'Electronic check'
GROUP BY contract, internetservice, paymentmethod;

-- Top 10 by monthly charges
SELECT customerid, contract, internetservice, monthlycharges, totalcharges, churn
FROM customer_churn_clean
ORDER BY monthlycharges DESC
LIMIT 10;
