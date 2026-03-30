-- customers_load.sql

DROP TABLE IF EXISTS retail.customers;
DROP TABLE IF EXISTS retail.customers_raw;

CREATE TABLE retail.customers_raw (
    customer_key TEXT,
    gender TEXT,
    customer_name TEXT,
    city TEXT,
    state_code TEXT,
    state TEXT,
    zip_code TEXT,
    country TEXT,
    continent TEXT,
    birthday TEXT
);

-- CSV hier per pgAdmin in retail.customers_raw importieren

CREATE TABLE retail.customers (
    customer_key INTEGER,
    gender TEXT,
    customer_name TEXT,
    city TEXT,
    state_code TEXT,
    state TEXT,
    zip_code TEXT,
    country TEXT,
    continent TEXT,
    birthday DATE
);

INSERT INTO retail.customers (
    customer_key,
    gender,
    customer_name,
    city,
    state_code,
    state,
    zip_code,
    country,
    continent,
    birthday
)
SELECT
    customer_key::INTEGER,
    gender,
    customer_name,
    city,
    state_code,
    state,
    zip_code,
    country,
    continent,
    TO_DATE(birthday, 'MM/DD/YYYY')
FROM retail.customers_raw;

-- Validierung
SELECT COUNT(*) AS raw_count
FROM retail.customers_raw;

SELECT COUNT(*) AS clean_count
FROM retail.customers;

SELECT *
FROM retail.customers
LIMIT 10;

SELECT *
FROM retail.customers
WHERE customer_key IS NULL;

SELECT
    customer_key,
    COUNT(*) AS cnt
FROM retail.customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

SELECT
    MIN(birthday) AS earliest_birthday,
    MAX(birthday) AS latest_birthday
FROM retail.customers;

SELECT *
FROM retail.customers
WHERE customer_name IS NULL
   OR country IS NULL;