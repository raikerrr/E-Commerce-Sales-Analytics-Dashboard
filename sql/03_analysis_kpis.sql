-- 03_analysis_kpis.sql
-- Create Views that can be directly imported into Power BI for dashboarding

-- 1. Overall Executive KPIs (Revenue, Order Count, Avg Order Value)
CREATE OR REPLACE VIEW vw_executive_kpis AS
SELECT 
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT transaction_id) AS total_orders,
    SUM(revenue) / COUNT(DISTINCT transaction_id) AS avg_order_value,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM clean_sales_transactions
WHERE status = 'Completed';

-- 2. Monthly Revenue Trend
CREATE OR REPLACE VIEW vw_monthly_revenue_trend AS
SELECT 
    DATE_TRUNC('month', transaction_date) AS month,
    SUM(revenue) AS monthly_revenue,
    COUNT(transaction_id) AS total_sales
FROM clean_sales_transactions
WHERE status = 'Completed'
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;

-- 3. Product Performance 
CREATE OR REPLACE VIEW vw_product_performance AS
SELECT 
    product_name,
    category,
    SUM(quantity) AS total_units_sold,
    SUM(revenue) AS total_revenue
FROM clean_sales_transactions
WHERE status = 'Completed'
GROUP BY product_name, category
ORDER BY total_revenue DESC;

-- 4. Customer Segmentation (RFM: Recency, Frequency, Monetary - simplified)
CREATE OR REPLACE VIEW vw_customer_segmentation AS
SELECT 
    customer_id,
    MAX(transaction_date) AS last_purchase_date,
    COUNT(transaction_id) AS total_purchases,
    SUM(revenue) AS total_spent,
    CASE 
        WHEN SUM(revenue) > 2000 THEN 'High Value'
        WHEN SUM(revenue) BETWEEN 500 AND 2000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM clean_sales_transactions
WHERE status = 'Completed'
GROUP BY customer_id;

-- 5. Return/Cancellation Rate by Category
CREATE OR REPLACE VIEW vw_category_return_rates AS
SELECT 
    category,
    COUNT(CASE WHEN status IN ('Returned', 'Canceled') THEN 1 END) AS failed_orders,
    COUNT(*) AS total_orders,
    (COUNT(CASE WHEN status IN ('Returned', 'Canceled') THEN 1 END) * 100.0 / COUNT(*)) AS return_rate_percentage
FROM clean_sales_transactions
GROUP BY category
ORDER BY return_rate_percentage DESC;
