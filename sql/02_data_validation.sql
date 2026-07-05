-- 02_data_validation.sql
-- Basic checks after CSV import

SELECT COUNT(*) AS total_rows FROM customer_churn;
SELECT * FROM customer_churn LIMIT 5;

-- Duplicate customer IDs (expect 0)
SELECT customerid, COUNT(*) AS cnt
FROM customer_churn
GROUP BY customerid
HAVING COUNT(*) > 1;

-- Nulls in key columns
SELECT
    COUNT(*) FILTER (WHERE customerid IS NULL)     AS null_id,
    COUNT(*) FILTER (WHERE churn IS NULL)          AS null_churn,
    COUNT(*) FILTER (WHERE tenure IS NULL)         AS null_tenure,
    COUNT(*) FILTER (WHERE monthlycharges IS NULL) AS null_monthly_charges
FROM customer_churn;

-- Blank TotalCharges (new customers with tenure = 0)
SELECT COUNT(*) AS blank_total_charges
FROM customer_churn
WHERE TRIM(totalcharges) = '' OR totalcharges IS NULL;

-- Churn distribution
SELECT churn, COUNT(*) AS customers
FROM customer_churn
GROUP BY churn;

-- Tenure and charges range
SELECT
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    MIN(monthlycharges) AS min_charge,
    MAX(monthlycharges) AS max_charge
FROM customer_churn;

-- Contract and internet service breakdown
SELECT contract, COUNT(*) AS customers
FROM customer_churn
GROUP BY contract
ORDER BY customers DESC;

SELECT internetservice, COUNT(*) AS customers
FROM customer_churn
GROUP BY internetservice
ORDER BY customers DESC;

SELECT paymentmethod, COUNT(*) AS customers
FROM customer_churn
GROUP BY paymentmethod
ORDER BY customers DESC;
