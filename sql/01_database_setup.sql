-- 01_database_setup.sql
-- Create the raw customer_churn table for CSV import

DROP TABLE IF EXISTS customer_churn;

CREATE TABLE customer_churn (
    customerid       VARCHAR(20) PRIMARY KEY,
    gender           VARCHAR(10),
    seniorcitizen    SMALLINT,
    partner          VARCHAR(5),
    dependents       VARCHAR(5),
    tenure           INTEGER,
    phoneservice     VARCHAR(20),
    multiplelines    VARCHAR(25),
    internetservice  VARCHAR(20),
    onlinesecurity   VARCHAR(25),
    onlinebackup     VARCHAR(25),
    deviceprotection VARCHAR(25),
    techsupport      VARCHAR(25),
    streamingtv      VARCHAR(25),
    streamingmovies  VARCHAR(25),
    contract         VARCHAR(20),
    paperlessbilling VARCHAR(5),
    paymentmethod    VARCHAR(50),
    monthlycharges   NUMERIC(10,2),
    totalcharges     VARCHAR(20),
    churn            VARCHAR(5)
);

-- Import via pgAdmin:
-- Right-click customer_churn → Import/Export Data
-- File: data/raw/telco_customer_churn.csv
-- Header: Yes, Delimiter: comma, Encoding: UTF-8

-- Verify after import
SELECT COUNT(*) AS total_rows FROM customer_churn;
SELECT * FROM customer_churn LIMIT 5;
