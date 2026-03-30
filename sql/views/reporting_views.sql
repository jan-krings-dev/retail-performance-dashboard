-- reporting_views.sql

-- Basis-View mit den wichtigsten Kennzahlen auf Verkaufszeilenebene

DROP VIEW IF EXISTS retail.v_customer_geography_performance CASCADE;
DROP VIEW IF EXISTS retail.v_sales_trend_monthly CASCADE;
DROP VIEW IF EXISTS retail.v_store_performance CASCADE;
DROP VIEW IF EXISTS retail.v_product_performance CASCADE;
DROP VIEW IF EXISTS retail.v_sales_enriched CASCADE;
DROP VIEW IF EXISTS retail.v_sales_base CASCADE;

CREATE VIEW retail.v_sales_base AS
SELECT
    s.order_number,
    s.line_item,
    s.order_date,
    s.delivery_date,
    s.customer_key,
    s.store_key,
    s.product_key,
    s.quantity,
    s.currency_code,
    p.product_name,
    p.brand,
    p.color,
    p.subcategory,
    p.category,
    p.unit_cost_usd,
    p.unit_price_usd,
    s.quantity * p.unit_price_usd AS revenue_usd,
    s.quantity * p.unit_cost_usd AS cost_usd,
    (s.quantity * p.unit_price_usd) - (s.quantity * p.unit_cost_usd) AS profit_usd,
    CASE
        WHEN p.unit_price_usd = 0 THEN NULL
        ELSE (p.unit_price_usd - p.unit_cost_usd) / p.unit_price_usd
    END AS unit_margin_pct,
    CASE
        WHEN s.delivery_date IS NULL THEN NULL
        ELSE s.delivery_date - s.order_date
    END AS delivery_days
FROM retail.sales s
JOIN retail.products p
    ON s.product_key = p.product_key;

SELECT *
FROM retail.v_sales_base
LIMIT 10;


-- Verkaufsdaten mit Produkt-, Kunden- und Store-Infos anreichern

CREATE VIEW retail.v_sales_enriched AS
SELECT
    sb.order_number,
    sb.line_item,
    sb.order_date,
    sb.delivery_date,
    EXTRACT(YEAR FROM sb.order_date) AS order_year,
    EXTRACT(MONTH FROM sb.order_date) AS order_month,
    TO_CHAR(sb.order_date, 'YYYY-MM') AS order_year_month,
    sb.customer_key,
    c.gender,
    c.customer_name,
    c.city AS customer_city,
    c.state AS customer_state,
    c.country AS customer_country,
    c.continent AS customer_continent,
    c.birthday,
    sb.store_key,
    st.country AS store_country,
    st.state AS store_state,
    st.square_meters,
    st.open_date AS store_open_date,
    sb.product_key,
    sb.product_name,
    sb.brand,
    sb.color,
    sb.subcategory,
    sb.category,
    sb.quantity,
    sb.currency_code,
    sb.unit_cost_usd,
    sb.unit_price_usd,
    sb.revenue_usd,
    sb.cost_usd,
    sb.profit_usd,
    sb.unit_margin_pct,
    sb.delivery_days
FROM retail.v_sales_base sb
JOIN retail.customers c
    ON sb.customer_key = c.customer_key
JOIN retail.stores st
    ON sb.store_key = st.store_key;

SELECT *
FROM retail.v_sales_enriched
LIMIT 10;


-- Produkt-Performance für spätere Auswertungen im Dashboard

CREATE VIEW retail.v_product_performance AS
SELECT
    product_key,
    product_name,
    brand,
    subcategory,
    category,
    COUNT(*) AS line_count,
    SUM(quantity) AS units_sold,
    SUM(revenue_usd) AS total_revenue_usd,
    SUM(cost_usd) AS total_cost_usd,
    SUM(profit_usd) AS total_profit_usd,
    CASE
        WHEN SUM(revenue_usd) = 0 THEN NULL
        ELSE SUM(profit_usd) / SUM(revenue_usd)
    END AS profit_margin_pct
FROM retail.v_sales_enriched
GROUP BY
    product_key,
    product_name,
    brand,
    subcategory,
    category;

SELECT *
FROM retail.v_product_performance
LIMIT 10;


-- Store-Sicht mit Umsatz, Profit und Umsatz pro Quadratmeter

CREATE VIEW retail.v_store_performance AS
SELECT
    store_key,
    store_country,
    store_state,
    square_meters,
    COUNT(DISTINCT order_number) AS order_count,
    SUM(quantity) AS units_sold,
    SUM(revenue_usd) AS total_revenue_usd,
    SUM(cost_usd) AS total_cost_usd,
    SUM(profit_usd) AS total_profit_usd,
    AVG(delivery_days) AS avg_delivery_days,
    CASE
        WHEN SUM(revenue_usd) = 0 THEN NULL
        ELSE SUM(profit_usd) / SUM(revenue_usd)
    END AS profit_margin_pct,
    CASE
        WHEN square_meters IS NULL OR square_meters = 0 THEN NULL
        ELSE SUM(revenue_usd) / square_meters
    END AS revenue_per_square_meter
FROM retail.v_sales_enriched
GROUP BY
    store_key,
    store_country,
    store_state,
    square_meters;

SELECT *
FROM retail.v_store_performance
LIMIT 10;


-- Monatsübersicht für Umsatz- und Profittrend

CREATE VIEW retail.v_sales_trend_monthly AS
SELECT
    order_year,
    order_month,
    order_year_month,
    COUNT(DISTINCT order_number) AS order_count,
    SUM(quantity) AS units_sold,
    SUM(revenue_usd) AS total_revenue_usd,
    SUM(cost_usd) AS total_cost_usd,
    SUM(profit_usd) AS total_profit_usd,
    AVG(delivery_days) AS avg_delivery_days
FROM retail.v_sales_enriched
GROUP BY
    order_year,
    order_month,
    order_year_month
ORDER BY
    order_year,
    order_month;

SELECT *
FROM retail.v_sales_trend_monthly
LIMIT 10;


-- Kundensicht nach Land, Region und Geschlecht

CREATE VIEW retail.v_customer_geography_performance AS
SELECT
    customer_country,
    customer_state,
    customer_continent,
    gender,
    COUNT(DISTINCT customer_key) AS unique_customers,
    COUNT(DISTINCT order_number) AS order_count,
    SUM(quantity) AS units_sold,
    SUM(revenue_usd) AS total_revenue_usd,
    SUM(profit_usd) AS total_profit_usd
FROM retail.v_sales_enriched
GROUP BY
    customer_country,
    customer_state,
    customer_continent,
    gender;

SELECT *
FROM retail.v_customer_geography_performance
LIMIT 10;


-- prüfen, ob durch die Joins in v_sales_enriched Zeilen verloren gehen

SELECT COUNT(*) AS sales_rows
FROM retail.sales;

SELECT COUNT(*) AS enriched_rows
FROM retail.v_sales_enriched;


-- prüfen, ob Umsatz, Kosten oder Profit irgendwo unerwartet NULL sind

SELECT *
FROM retail.v_sales_base
WHERE revenue_usd IS NULL
   OR cost_usd IS NULL
   OR profit_usd IS NULL
LIMIT 10;


-- ein Großteil der Verkäufe hat kein Lieferdatum

SELECT
    COUNT(*) AS total_rows,
    COUNT(delivery_date) AS rows_with_delivery_date
FROM retail.sales;


-- prüfen, für welche Stores delivery_days überhaupt sinnvoll berechnet werden kann

SELECT
    store_key,
    COUNT(*) AS total_rows,
    COUNT(delivery_days) AS rows_with_delivery_days,
    AVG(delivery_days) AS avg_delivery_days
FROM retail.v_sales_enriched
GROUP BY store_key
ORDER BY rows_with_delivery_days ASC, total_rows DESC;


-- der Online-Store hat keine physische Fläche, deshalb ist revenue_per_square_meter dort NULL

SELECT *
FROM retail.stores
WHERE square_meters IS NULL;