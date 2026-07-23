-- ============================================================
-- E-COMMERCE SALES ANALYTICS PROJECT
-- DATA QUALITY AND DATA UNDERSTANDING
-- ============================================================


-- ============================================================
-- STEP 1: CHECK TOTAL RECORDS
-- ============================================================

SELECT
    COUNT(*) AS total_records
FROM online_retail;


-- ============================================================
-- STEP 2: CHECK TABLE STRUCTURE
-- ============================================================

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'online_retail'
ORDER BY ordinal_position;


-- ============================================================
-- STEP 3: CHECK MISSING VALUES
-- ============================================================

SELECT
    SUM(CASE WHEN invoice_no IS NULL THEN 1 ELSE 0 END) AS missing_invoice_no,
    SUM(CASE WHEN stock_code IS NULL THEN 1 ELSE 0 END) AS missing_stock_code,
    SUM(CASE WHEN description IS NULL THEN 1 ELSE 0 END) AS missing_description,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,
    SUM(CASE WHEN invoice_date IS NULL THEN 1 ELSE 0 END) AS missing_invoice_date,
    SUM(CASE WHEN unit_price IS NULL THEN 1 ELSE 0 END) AS missing_unit_price,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS missing_country
FROM online_retail;


-- ============================================================
-- STEP 4: CHECK DUPLICATE RECORDS
-- ============================================================

SELECT
    invoice_no,
    stock_code,
    invoice_date,
    quantity,
    unit_price,
    COUNT(*) AS duplicate_count
FROM online_retail
GROUP BY
    invoice_no,
    stock_code,
    invoice_date,
    quantity,
    unit_price
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


-- ============================================================
-- STEP 5: CHECK CANCELLED TRANSACTIONS
-- Invoice numbers beginning with 'C' represent cancellations
-- ============================================================

SELECT
    COUNT(*) AS cancelled_transactions
FROM online_retail
WHERE invoice_no LIKE 'C%';


-- ============================================================
-- STEP 6: CHECK INVALID QUANTITY VALUES
-- ============================================================

SELECT
    COUNT(*) AS invalid_quantity_records
FROM online_retail
WHERE quantity <= 0;


-- ============================================================
-- STEP 7: CHECK INVALID UNIT PRICE VALUES
-- ============================================================

SELECT
    COUNT(*) AS invalid_price_records
FROM online_retail
WHERE unit_price <= 0;


-- ============================================================
-- STEP 8: CHECK DISTINCT COUNTRIES
-- ============================================================

SELECT
    COUNT(DISTINCT country) AS total_countries
FROM online_retail;


-- ============================================================
-- STEP 9: CHECK DISTINCT CUSTOMERS
-- ============================================================

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM online_retail
WHERE customer_id IS NOT NULL;


-- ============================================================
-- STEP 10: CHECK DISTINCT PRODUCTS
-- ============================================================

SELECT
    COUNT(DISTINCT stock_code) AS total_products
FROM online_retail;


-- ============================================================
-- STEP 11: CHECK DATE RANGE
-- ============================================================

SELECT
    MIN(invoice_date) AS first_transaction_date,
    MAX(invoice_date) AS last_transaction_date
FROM online_retail;


-- ============================================================
-- STEP 12: CHECK DATA AFTER CLEANING CONDITIONS
-- ============================================================

SELECT
    COUNT(*) AS valid_transaction_records
FROM online_retail
WHERE
    quantity > 0
    AND unit_price > 0
    AND invoice_no NOT LIKE 'C%';


-- ============================================================
-- STEP 13: COMPARE RAW VS VALID RECORDS
-- ============================================================

SELECT
    COUNT(*) AS raw_records,

    SUM(
        CASE
            WHEN quantity > 0
             AND unit_price > 0
             AND invoice_no NOT LIKE 'C%'
            THEN 1
            ELSE 0
        END
    ) AS valid_records,

    SUM(
        CASE
            WHEN NOT (
                quantity > 0
                AND unit_price > 0
                AND invoice_no NOT LIKE 'C%'
            )
            THEN 1
            ELSE 0
        END
    ) AS excluded_records

FROM online_retail;
-- ============================================================
-- STEP 14: CHECK INVALID STOCK CODE TYPES
-- Identifies non-numeric stock codes such as service entries
-- ============================================================

SELECT
    stock_code,
    description,
    COUNT(*) AS record_count
FROM online_retail
WHERE stock_code IS NOT NULL
  AND stock_code !~ '^[0-9]+$'
GROUP BY
    stock_code,
    description
ORDER BY record_count DESC;
-- ============================================================

-- STEP 15: FINAL DATA QUALITY SUMMARY
-- ============================================================
SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN customer_id IS NULL
            THEN 1 ELSE 0
        END
    ) AS missing_customer_ids,

    SUM(
        CASE
            WHEN quantity IS NULL
                 OR quantity <= 0
            THEN 1 ELSE 0
        END
    ) AS invalid_quantities,

    SUM(
        CASE
            WHEN unit_price IS NULL
                 OR unit_price <= 0
            THEN 1 ELSE 0
        END
    ) AS invalid_prices,

    SUM(
        CASE
            WHEN invoice_no LIKE 'C%'
            THEN 1 ELSE 0
        END
    ) AS cancelled_transactions

FROM online_retail;
