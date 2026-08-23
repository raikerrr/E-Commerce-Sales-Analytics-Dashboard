-- 02_data_cleaning.sql
-- Fix the problems identified in the project write-up: Duplicates and Missing Values

-- 1. Create a clean table for our downstream analysis
CREATE TABLE clean_sales_transactions AS
WITH Deduplicated AS (
    -- Use ROW_NUMBER to identify duplicates based on transaction_id
    SELECT 
        *,
        ROW_NUMBER() OVER(PARTITION BY transaction_id ORDER BY transaction_date DESC) as row_num
    FROM raw_sales_transactions
),
Cleaned AS (
    SELECT 
        transaction_id,
        customer_id,
        product_name,
        category,
        transaction_date,
        quantity,
        price,
        -- Fix missing revenue by recalculating it (quantity * price) if it's null
        COALESCE(revenue, (quantity * price)) AS revenue,
        status
    FROM Deduplicated
    WHERE row_num = 1 -- Keep only the first instance of each transaction_id
)
SELECT * FROM Cleaned
-- Exclude canceled or returned orders if we only want successful revenue, 
-- or keep them but filter in Power BI. Let's keep them and flag them.
;

-- Verify the cleaning:
-- Check for duplicates
SELECT transaction_id, COUNT(*)
FROM clean_sales_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- Check for null revenue
SELECT COUNT(*) 
FROM clean_sales_transactions
WHERE revenue IS NULL;
