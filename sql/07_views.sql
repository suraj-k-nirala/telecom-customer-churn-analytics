-- 07_views.sql
-- Views for Power BI and reporting

DROP VIEW IF EXISTS vw_kpi_summary;
DROP VIEW IF EXISTS vw_churn_by_contract;
DROP VIEW IF EXISTS vw_churn_by_segment;
DROP VIEW IF EXISTS vw_churn_by_payment;
DROP VIEW IF EXISTS vw_customer_detail;

CREATE VIEW vw_kpi_summary AS
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'No') AS active_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(SUM(monthlycharges), 2) AS total_monthly_revenue,
    ROUND(SUM(monthlycharges) FILTER (WHERE churn = 'Yes'), 2) AS monthly_revenue_lost,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge,
    ROUND(AVG(tenure), 1) AS avg_tenure_months
FROM customer_churn_clean;

CREATE VIEW vw_churn_by_contract AS
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(is_churned) AS churned_customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_clean
GROUP BY contract;

CREATE VIEW vw_churn_by_segment AS
SELECT
    tenure_band,
    contract,
    internetservice,
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(is_churned) AS churned_customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN is_churned = 1 THEN monthlycharges ELSE 0 END), 2) AS revenue_lost
FROM customer_churn_clean
GROUP BY tenure_band, contract, internetservice, paymentmethod;

CREATE VIEW vw_churn_by_payment AS
SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(is_churned) AS churned_customers,
    ROUND(AVG(is_churned) * 100, 2) AS churn_rate_pct
FROM customer_churn_clean
GROUP BY paymentmethod;

CREATE VIEW vw_customer_detail AS
SELECT
    customerid, gender, seniorcitizen, partner, dependents,
    tenure, tenure_band,
    phoneservice, multiplelines,
    internetservice, onlinesecurity, onlinebackup,
    deviceprotection, techsupport, streamingtv, streamingmovies,
    contract, paperlessbilling, paymentmethod,
    monthlycharges, totalcharges, churn, is_churned
FROM customer_churn_clean;

-- Test
SELECT * FROM vw_kpi_summary;
SELECT * FROM vw_churn_by_contract ORDER BY churn_rate_pct DESC;
