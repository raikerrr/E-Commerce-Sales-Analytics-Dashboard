# 🚀 How to Run This Project

This guide provides step-by-step instructions on how to execute this project from scratch on your local machine.

## Phase 1: Generate the Raw Data
We need to generate the mock dataset of 50,000+ transactions that includes our intentional "dirty data" (duplicates and missing values).

1. Ensure you have **Python** installed on your computer. (Download from [python.org](https://www.python.org/downloads/)).
2. Open your terminal (Command Prompt or PowerShell).
3. Navigate to the project directory:
   ```bash
   cd "e:\E-Commerce Sales Analytics Dashboard\scripts"
   ```
4. Run the data generator script:
   ```bash
   python generate_data.py
   ```
   *Success:* This will create a file named `sales_transactions.csv` inside your `data/` folder.

## Phase 2: Setup the SQL Database
You need a SQL database engine to process the data. (PostgreSQL, MySQL, or Microsoft SQL Server work perfectly). 

1. Open your preferred SQL IDE (e.g., pgAdmin, DBeaver, SQL Server Management Studio).
2. Create a new, empty database named `ecommerce_analytics`.
3. Open the script **`sql/01_schema.sql`** and run it to create the empty `raw_sales_transactions` table.
4. **Import the CSV Data:** Use your SQL client's import tool to load `data/sales_transactions.csv` into the `raw_sales_transactions` table. 
   *(If using PostgreSQL, you can use the `COPY` command provided at the bottom of the 01_schema.sql file).*

## Phase 3: Execute Data Cleaning & Aggregation
Now we will use SQL to clean the data and prep it for Power BI.

1. Open **`sql/02_data_cleaning.sql`** and execute it. 
   *This creates the `clean_sales_transactions` table, removing the duplicates and fixing missing revenue values.*
2. Open **`sql/03_analysis_kpis.sql`** and execute it.
   *This generates several SQL `VIEWS` (virtual tables) that pre-calculate our KPIs so Power BI doesn't have to work as hard.*

## Phase 4: Build the Power BI Dashboard
Connect your visualization tool to the clean data.

1. Open **Power BI Desktop**.
2. Click **Get Data** -> **SQL Server** (or PostgreSQL, depending on what you used in Phase 2).
3. Enter your database credentials (`localhost`, database: `ecommerce_analytics`).
4. A navigator window will appear. Select the `clean_sales_transactions` table and the 5 views we created (`vw_executive_kpis`, `vw_monthly_revenue_trend`, etc.). Click **Load**.
5. Open the **`docs/PowerBI_Guide.md`** file in this repository and follow the instructions to create your DAX measures and drag-and-drop your visualizations!
