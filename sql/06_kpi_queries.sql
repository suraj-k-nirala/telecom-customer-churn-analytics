-- 06_kpi_queries.sql
-- Core KPIs for dashboard and reporting

SELECT
    COUNT(*)                                                              AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'No')                                 AS active_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes')                                AS churned_customers,
    ROUND(COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2)  AS churn_rate_pct,
    ROUND(SUM(monthlycharges), 2)                                        AS total_monthly_revenue,
    ROUND(SUM(monthlycharges) FILTER (WHERE churn = 'Yes'), 2)          AS monthly_revenue_lost,
    ROUND(AVG(monthlycharges), 2)                                        AS avg_monthly_charge,
    ROUND(AVG(tenure), 1)                                                AS avg_tenure_months,
    ROUND(AVG(totalcharges), 2)                                          AS avg_customer_lifetime_value
FROM customer_churn_clean;
