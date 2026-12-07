
USE workfirst;

SET SQL_SAFE_UPDATES = 0;

SELECT *
FROM `retail-sales-raw_`;

CREATE TABLE retail_sales_cleaning
LIKE `retail-sales-raw_`;

INSERT INTO retail_sales_cleaning
SELECT *
FROM `retail-sales-raw_`;

SELECT *
FROM retail_sales_cleaning;


SELECT COUNT(*) AS rows_before
FROM retail_sales_cleaning;

WITH DUPLICATE_CTE AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
               `order_id`,
                `date`,
                `region`,
                `category`,
                `quantity`,
                `unit_price`,
                `unit_cost`,
                `returned`
        ) AS row_num
    FROM retail_sales_cleaning
)
SELECT *
FROM DUPLICATE_CTE
WHERE row_num > 1;

CREATE TABLE retail_sales_duplicate_audit AS
SELECT *,
    ROW_NUMBER() OVER (
        PARTITION BY
            `order_id`,
            `date`,
            `region`,
            `category`,
            `quantity`,
            `unit_price`,
            `unit_cost`,
            `returned`
    ) AS row_num
FROM retail_sales_cleaning;

SELECT COUNT(*) AS duplicate_count
FROM retail_sales_duplicate_audit
WHERE row_num > 1;

-- TASK 1: DUPLICATE IDENTIFICATION
-- Total records before cleaning: 515
-- Exact duplicate records identified: 23
-- Expected records after duplicate removal: 492
-- First occurrence of each record will be retained.

SELECT COUNT(*) AS unique_records
FROM retail_sales_duplicate_audit
WHERE row_num = 1;

CREATE TABLE retail_sales_final AS
SELECT
    order_id,
    `date`,
    region,
    category,
    quantity,
    unit_price,
    unit_cost,
    returned
FROM retail_sales_cleaning2
WHERE row_num = 1;

SELECT COUNT(*) AS rows_after
FROM retail_sales_final;

-- TASK 1: DUPLICATE REMOVAL COMPLETED
-- Original records: 515
-- Duplicate records removed: 23
-- Remaining records: 492
-- Status: Successful

SELECT
  (SELECT COUNT(*) FROM retail_sales_cleaning) AS count_before,
  (SELECT COUNT(*) FROM retail_sales_final) AS count_after,
  (SELECT COUNT(*) FROM retail_sales_cleaning) - (SELECT COUNT(*) FROM retail_sales_final) AS rows_removed;
SELECT `date`
FROM retail_sales_final;

-- TASK 2: DATE VALIDATION
-- Records with invalid-date: 9
-- Action: These records will be quarantined.
-- Original date values will be preserved.

SELECT COUNT(*) AS invalid_date_count
FROM retail_sales_final
WHERE TRIM(`date`) = 'invalid-date';

SELECT COUNT(*) AS missing_unit_price
FROM retail_sales_final
WHERE unit_price IS NULL
   OR TRIM(CAST(unit_price AS CHAR)) = '';
   
   UPDATE retail_sales_final
SET category = TRIM(category)
WHERE category IS NOT NULL;

CREATE TABLE retail_sales_quarantine AS
SELECT *
FROM retail_sales_final
WHERE TRIM(`date`) = 'invalid-date';

SELECT COUNT(*) AS quarantined_records
FROM retail_sales_quarantine;

CREATE TABLE retail_sales_accepted AS
SELECT *
FROM retail_sales_final
WHERE TRIM(`date`) <> 'invalid-date'
  AND unit_price IS NOT NULL;

SELECT COUNT(*) AS accepted_records
FROM retail_sales_accepted;

DESCRIBE retail_sales_accepted;

ALTER TABLE retail_sales_accepted
ADD COLUMN sql_date DATE;

UPDATE retail_sales_accepted
SET sql_date = STR_TO_DATE(`date`, '%m/%d/%Y');

SELECT
    `date` AS raw_date,
    sql_date
FROM retail_sales_accepted;

SELECT COUNT(*) AS failed_date_conversion
FROM retail_sales_accepted
WHERE sql_date IS NULL;

-- TASK 2: DATE VALIDATION
-- Invalid dates identified: 9
-- Invalid records quarantined: 9
-- Accepted records: 483
-- Failed date conversions: 0
-- Date conversion: Successful

SELECT
    returned,
    COUNT(*) AS total_records
FROM retail_sales_accepted
GROUP BY returned;

SELECT
    order_id,
    quantity,
    unit_price,
    quantity * unit_price AS sales_amount
FROM retail_sales_accepted
WHERE returned = 0;

ALTER TABLE retail_sales_accepted
ADD COLUMN sales_amount DECIMAL(12,2);

UPDATE retail_sales_accepted
SET sales_amount =
    CASE
        WHEN returned = 0
        THEN quantity * unit_price
        ELSE NULL
    END;
    
    SELECT *
FROM retail_sales_accepted;

SELECT
    COUNT(sales_amount) AS valid_sales_records,
    SUM(sales_amount) AS total_sales
FROM retail_sales_accepted
WHERE returned = 0;

SELECT
    (SELECT COUNT(*)
     FROM retail_sales_cleaning) AS records_before,

    (SELECT COUNT(*)
     FROM retail_sales_duplicate_audit
     WHERE row_num > 1) AS duplicates,

    (SELECT COUNT(*)
     FROM retail_sales_quarantine) AS quarantined,

    (SELECT COUNT(*)
     FROM retail_sales_accepted) AS accepted;
     
     SELECT
    returned,
    COUNT(*) AS total_records,
    COUNT(sales_amount) AS calculated_sales
FROM retail_sales_accepted
GROUP BY returned;

SELECT
    SUM(sales_amount) AS total_sales_revenue
FROM retail_sales_accepted
WHERE returned = 0;

SELECT
    order_id,
    quantity,
    unit_price,
    sales_amount,
    (quantity * unit_price) AS expected_amount
FROM retail_sales_accepted
WHERE returned = 0
LIMIT 5;

SELECT
    NULL AS unit_price,
    CASE
        WHEN NULL IS NULL THEN 'REJECTED - Missing unit price'
        ELSE 'ACCEPTED'
    END AS test_result;
    
    SELECT
    'invalid-date' AS test_date,
    STR_TO_DATE('invalid-date', '%m/%d/%Y') AS converted_date;
    
    SELECT
    order_id,
    COUNT(*) AS order_id_count
FROM retail_sales_cleaning
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY order_id_count DESC;

SELECT *
FROM retail_sales_duplicate_audit
WHERE row_num > 1
ORDER BY order_id;

SELECT *
FROM retail_sales_duplicate_audit
WHERE order_id = 'ORD-0003'
ORDER BY row_num;

SELECT *
FROM retail_sales_accepted;
