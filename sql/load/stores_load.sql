-- stores_load.sql

DROP TABLE IF EXISTS retail.stores;
DROP TABLE IF EXISTS retail.stores_raw;

CREATE TABLE retail.stores_raw (
    store_key TEXT,
    country TEXT,
    state TEXT,
    square_meters TEXT,
    open_date TEXT
);

-- CSV hier per pgAdmin in retail.stores_raw importieren

CREATE TABLE retail.stores (
    store_key INTEGER,
    country TEXT,
    state TEXT,
    square_meters INTEGER,
    open_date DATE
);

INSERT INTO retail.stores (
    store_key,
    country,
    state,
    square_meters,
    open_date
)
SELECT
    store_key::INTEGER,
    country,
    state,
    square_meters::INTEGER,
    TO_DATE(open_date, 'MM/DD/YYYY')
FROM retail.stores_raw;

-- Validierung
SELECT COUNT(*) AS raw_count
FROM retail.stores_raw;

SELECT COUNT(*) AS clean_count
FROM retail.stores;

SELECT *
FROM retail.stores
LIMIT 10;

SELECT *
FROM retail.stores
WHERE store_key IS NULL;

SELECT
    store_key,
    COUNT(*) AS cnt
FROM retail.stores
GROUP BY store_key
HAVING COUNT(*) > 1;

SELECT
    MIN(square_meters) AS min_square_meters,
    MAX(square_meters) AS max_square_meters
FROM retail.stores;

SELECT
    MIN(open_date) AS earliest_open_date,
    MAX(open_date) AS latest_open_date
FROM retail.stores;