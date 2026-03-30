-- products_load.sql

DROP TABLE IF EXISTS retail.products;
DROP TABLE IF EXISTS retail.products_raw;

CREATE TABLE retail.products_raw (
    product_key TEXT,
    product_name TEXT,
    brand TEXT,
    color TEXT,
    unit_cost_usd TEXT,
    unit_price_usd TEXT,
    subcategory_key TEXT,
    subcategory TEXT,
    category_key TEXT,
    category TEXT
);

-- CSV hier per pgAdmin in retail.products_raw importieren

CREATE TABLE retail.products (
    product_key INTEGER,
    product_name TEXT,
    brand TEXT,
    color TEXT,
    unit_cost_usd NUMERIC(10,2),
    unit_price_usd NUMERIC(10,2),
    subcategory_key INTEGER,
    subcategory TEXT,
    category_key INTEGER,
    category TEXT
);

INSERT INTO retail.products (
    product_key,
    product_name,
    brand,
    color,
    unit_cost_usd,
    unit_price_usd,
    subcategory_key,
    subcategory,
    category_key,
    category
)
SELECT
    product_key::INTEGER,
    product_name,
    brand,
    color,
    TRIM(REPLACE(REPLACE(unit_cost_usd, '$', ''), ',', ''))::NUMERIC(10,2),
    TRIM(REPLACE(REPLACE(unit_price_usd, '$', ''), ',', ''))::NUMERIC(10,2),
    subcategory_key::INTEGER,
    subcategory,
    category_key::INTEGER,
    category
FROM retail.products_raw;

-- Validierung
SELECT COUNT(*) AS raw_count
FROM retail.products_raw;

SELECT COUNT(*) AS clean_count
FROM retail.products;

SELECT *
FROM retail.products
LIMIT 10;

SELECT
    MIN(unit_cost_usd) AS min_cost,
    MAX(unit_cost_usd) AS max_cost,
    MIN(unit_price_usd) AS min_price,
    MAX(unit_price_usd) AS max_price
FROM retail.products;

SELECT *
FROM retail.products
WHERE product_key IS NULL;

SELECT
    product_key,
    COUNT(*) AS cnt
FROM retail.products
GROUP BY product_key
HAVING COUNT(*) > 1;