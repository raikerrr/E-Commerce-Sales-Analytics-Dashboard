-- 01_schema.sql
-- Create the raw transactions table to import the CSV data

CREATE TABLE IF NOT EXISTS raw_sales_transactions (
    transaction_id VARCHAR(50),
    customer_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    transaction_date DATE,
    quantity INT,
    price DECIMAL(10, 2),
    revenue DECIMAL(10, 2),
    status VARCHAR(20)
);

-- Note: You can import the CSV into this table using your SQL client's import wizard
-- e.g., in PostgreSQL:
-- COPY raw_sales_transactions FROM 'E:/E-Commerce Sales Analytics Dashboard/data/sales_transactions.csv' DELIMITER ',' CSV HEADER;
