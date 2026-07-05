-- 05_customer_segmentation.sql
-- Segment customers to identify high-risk groups and revenue at risk

-- Churn by contract and internet service
SELECT
    contract,
    internetservice,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_clean
GROUP BY contract, internetservice
HAVING COUNT(*) >= 30
ORDER BY churn_rate_pct DESC;

-- High-risk segments (contract + payment + internet)
SELECT
    contract,
    paymentmethod,
    internetservice,
    COUNT(*) AS customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN is_churned = 1 THEN monthlycharges ELSE 0 END), 2) AS revenue_lost
FROM customer_churn_clean
GROUP BY contract, paymentmethod, internetservice
HAVING COUNT(*) >= 20
ORDER BY churn_rate_pct DESC
LIMIT 15;

-- Revenue at risk by tenure band
SELECT
    tenure_band,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(SUM(CASE WHEN is_churned = 1 THEN monthlycharges ELSE 0 END), 2) AS monthly_revenue_lost,
    ROUND(AVG(CASE WHEN is_churned = 1 THEN monthlycharges END), 2) AS avg_lost_per_churned
FROM customer_churn_clean
GROUP BY tenure_band
ORDER BY tenure_band;

-- Senior vs non-senior
SELECT
    CASE WHEN seniorcitizen = 1 THEN 'Senior' ELSE 'Non-Senior' END AS segment,
    COUNT(*) AS customers,
    SUM(is_churned) AS churned,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY seniorcitizen;

-- Tech support impact on churn (DSL and Fiber only)
SELECT
    internetservice,
    techsupport,
    COUNT(*) AS customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
WHERE internetservice IN ('DSL', 'Fiber optic')
GROUP BY internetservice, techsupport
ORDER BY internetservice, churn_rate_pct DESC;

-- Monthly charge segments
SELECT
    CASE
        WHEN monthlycharges < 35 THEN 'Low (<$35)'
        WHEN monthlycharges < 70 THEN 'Medium ($35-$70)'
        ELSE 'High (>$70)'
    END AS charge_segment,
    COUNT(*) AS customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY charge_segment
ORDER BY churn_rate_pct DESC;
