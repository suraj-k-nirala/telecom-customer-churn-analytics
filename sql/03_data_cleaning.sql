-- 03_data_cleaning.sql
-- Build customer_churn_clean from the raw table

DROP TABLE IF EXISTS customer_churn_clean CASCADE;

CREATE TABLE customer_churn_clean AS
SELECT
    customerid,
    gender,
    seniorcitizen,
    partner,
    dependents,
    tenure,
    phoneservice,
    multiplelines,
    internetservice,
    onlinesecurity,
    onlinebackup,
    deviceprotection,
    techsupport,
    streamingtv,
    streamingmovies,
    contract,
    paperlessbilling,
    paymentmethod,
    monthlycharges,
    CASE
        WHEN TRIM(totalcharges) = '' OR totalcharges IS NULL THEN NULL
        ELSE totalcharges::NUMERIC(10,2)
    END AS totalcharges,
    churn,
    CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END AS is_churned
FROM customer_churn;

ALTER TABLE customer_churn_clean ADD PRIMARY KEY (customerid);

ALTER TABLE customer_churn_clean ADD COLUMN tenure_band VARCHAR(20);

UPDATE customer_churn_clean
SET tenure_band = CASE
    WHEN tenure <= 12 THEN '0-1 Year'
    WHEN tenure <= 24 THEN '1-2 Years'
    WHEN tenure <= 48 THEN '2-4 Years'
    WHEN tenure <= 60 THEN '4-5 Years'
    ELSE '5+ Years'
END;

-- Validate
SELECT COUNT(*) AS total_rows FROM customer_churn_clean;

SELECT COUNT(*) AS null_totalcharges
FROM customer_churn_clean
WHERE totalcharges IS NULL;

SELECT tenure_band, COUNT(*) AS customers
FROM customer_churn_clean
GROUP BY tenure_band
ORDER BY tenure_band;
