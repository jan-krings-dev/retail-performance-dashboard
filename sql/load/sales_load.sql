-- sales_load.sql

DROP TABLE IF EXISTS retail.sales;
DROP TABLE IF EXISTS retail.sales_raw;

CREATE TABLE retail.sales_raw (
    order_number TEXT,
    line_item TEXT,
    order_date TEXT,
    delivery_date TEXT,
    customer_key TEXT,
    store_key TEXT,
    product_key TEXT,
    quantity TEXT,
    currency_code TEXT
);

-- CSV hier per pgAdmin in retail.sales_raw importieren

CREATE TABLE retail.sales (
    order_number INTEGER,
    line_item INTEGER,
    order_date DATE,
    delivery_date DATE,
    customer_key INTEGER,
    store_key INTEGER,
    product_key INTEGER,
    quantity INTEGER,
    currency_code TEXT
);

INSERT INTO retail.sales (
    order_number,
    line_item,
    order_date,
    delivery_date,
    customer_key,
    store_key,
    product_key,
    quantity,
    currency_code
)
SELECT
    order_number::INTEGER,
    line_item::INTEGER,
    TO_DATE(order_date, 'MM/DD/YYYY'),
    TO_DATE(NULLIF(delivery_date, ''), 'MM/DD/YYYY'),
    customer_key::INTEGER,
    store_key::INTEGER,
    product_key::INTEGER,
    quantity::INTEGER,
    currency_code
FROM retail.sales_raw;

-- Validierung
SELECT COUNT(*) AS raw_count
FROM retail.sales_raw;

SELECT COUNT(*) AS clean_count
FROM retail.sales;

SELECT *
FROM retail.sales
LIMIT 10;

SELECT *
FROM retail.sales
WHERE order_number IS NULL
   OR line_item IS NULL;

SELECT
    order_number,
    line_item,
    COUNT(*) AS cnt
FROM retail.sales
GROUP BY order_number, line_item
HAVING COUNT(*) > 1;