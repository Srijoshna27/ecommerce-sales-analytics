-- ============================================================
-- E-COMMERCE SALES ANALYTICS PROJECT
-- BUSINESS ANALYSIS QUERIES
-- ============================================================


-- ============================================================
-- STEP 1: CREATE CLEAN ANALYSIS VIEW
-- ============================================================

CREATE OR REPLACE VIEW clean_online_retail AS
SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    quantity * unit_price AS revenue
FROM online_retail
WHERE
    quantity > 0
    AND unit_price > 0
    AND invoice_no NOT LIKE 'C%';


-- ============================================================
-- STEP 2: BUSINESS KPIs
-- ============================================================

SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM clean_online_retail
WHERE customer_id IS NOT NULL;


-- ============================================================
-- STEP 3: MONTHLY REVENUE ANALYSIS
-- ============================================================

SELECT
    DATE_TRUNC('month', invoice_date)::DATE AS month,
    ROUND(SUM(revenue), 2) AS monthly_revenue
FROM clean_online_retail
GROUP BY month
ORDER BY month;


-- ============================================================
-- STEP 4: TOP 10 PRODUCTS BY REVENUE
-- Excluding service and non-product entries
-- ============================================================

SELECT
    stock_code,
    description,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM clean_online_retail
WHERE
    description IS NOT NULL
    AND stock_code ~ '^[0-9]+$'
GROUP BY
    stock_code,
    description
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- STEP 5: COUNTRY-WISE REVENUE ANALYSIS
-- ============================================================

SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM clean_online_retail
GROUP BY country
ORDER BY total_revenue DESC;


-- ============================================================
-- STEP 6: TOP 10 COUNTRIES BY REVENUE
-- ============================================================

SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM clean_online_retail
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- STEP 7: HIGH-VALUE CUSTOMERS
-- Customers generating more than £10,000
-- ============================================================

SELECT
    customer_id,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM clean_online_retail
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING SUM(revenue) > 10000
ORDER BY total_revenue DESC;


-- ============================================================
-- STEP 8: REPEAT CUSTOMER ANALYSIS
-- ============================================================

SELECT
    customer_id,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM clean_online_retail
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING COUNT(DISTINCT invoice_no) > 1
ORDER BY total_orders DESC;


-- ============================================================
-- STEP 9: REPEAT CUSTOMER PERCENTAGE
-- ============================================================

SELECT
    ROUND(
        100.0 * COUNT(*) /
        (
            SELECT COUNT(DISTINCT customer_id)
            FROM clean_online_retail
            WHERE customer_id IS NOT NULL
        ),
        2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_id
    FROM clean_online_retail
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
    HAVING COUNT(DISTINCT invoice_no) > 1
) AS repeat_customers;


-- ============================================================
-- STEP 10: AVERAGE ORDER VALUE
-- ============================================================

SELECT
    ROUND(
        SUM(revenue) / COUNT(DISTINCT invoice_no),
        2
    ) AS average_order_value
FROM clean_online_retail;


-- ============================================================
-- STEP 11: CUSTOMER REVENUE RANKING
-- Using RANK() Window Function
-- ============================================================

SELECT
    customer_id,
    ROUND(SUM(revenue), 2) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(revenue) DESC
    ) AS revenue_rank
FROM clean_online_retail
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY revenue_rank
LIMIT 10;


-- ============================================================
-- STEP 12: MONTH-OVER-MONTH REVENUE ANALYSIS
-- Using LAG() Window Function
-- ============================================================

WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', invoice_date)::DATE AS month,
        ROUND(SUM(revenue), 2) AS monthly_revenue
    FROM clean_online_retail
    GROUP BY month
),

revenue_changes AS (
    SELECT
        month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    month,
    monthly_revenue,
    previous_month_revenue,
    ROUND(
        monthly_revenue - previous_month_revenue,
        2
    ) AS revenue_change
FROM revenue_changes
WHERE previous_month_revenue IS NOT NULL
ORDER BY revenue_change DESC
LIMIT 1;


-- ============================================================
-- STEP 13: CUSTOMER SEGMENTATION
-- Using CASE WHEN
-- ============================================================

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(revenue) AS total_revenue
    FROM clean_online_retail
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)

SELECT
    customer_id,
    ROUND(total_revenue, 2) AS total_revenue,
    CASE
        WHEN total_revenue >= 10000 THEN 'High Value'
        WHEN total_revenue >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customer_revenue
ORDER BY total_revenue DESC;


-- ============================================================
-- STEP 14: HIGH-VALUE CUSTOMER REVENUE CONTRIBUTION
-- ============================================================

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(revenue) AS total_revenue
    FROM clean_online_retail
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)

SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN total_revenue >= 10000
                THEN total_revenue
                ELSE 0
            END
        ) / SUM(total_revenue),
        2
    ) AS high_value_revenue_percentage
FROM customer_revenue;


-- ============================================================
-- STEP 15: ACTUAL PRODUCT REVENUE ANALYSIS
-- Excluding service and non-product entries
-- ============================================================

SELECT
    stock_code,
    description,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM clean_online_retail
WHERE
    description IS NOT NULL
    AND stock_code ~ '^[0-9]+$'
GROUP BY
    stock_code,
    description
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- STEP 16: PRODUCT QUANTITY VS REVENUE ANALYSIS
-- ============================================================

SELECT
    stock_code,
    description,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM clean_online_retail
WHERE
    description IS NOT NULL
    AND stock_code ~ '^[0-9]+$'
GROUP BY
    stock_code,
    description
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- ============================================================
-- STEP 17: PRODUCT REVENUE EFFICIENCY
-- Revenue per unit for valid product entries
-- ============================================================

SELECT
    stock_code,
    description,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
        SUM(revenue) / SUM(quantity),
        2
    ) AS revenue_per_unit
FROM clean_online_retail
WHERE
    description IS NOT NULL
    AND stock_code ~ '^[0-9]+$'
GROUP BY
    stock_code,
    description
HAVING SUM(quantity) > 1
ORDER BY revenue_per_unit DESC
LIMIT 10;