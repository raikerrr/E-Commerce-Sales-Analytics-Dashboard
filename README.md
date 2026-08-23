# E-Commerce Sales Analytics Dashboard

## 📌 Overview
An end-to-end data analytics project that processes over 50,000 sales transactions to deliver actionable business insights. This project utilizes SQL for robust data cleaning, transformation, and aggregation, paired with Power BI for building interactive, KPI-driven dashboards.

## 🏗️ System Architecture Flow

```mermaid
flowchart LR
    A[📦 Sales Dataset\nTransaction Records] --> B[🗄️ SQL Processing\nData Cleaning & Queries]
    B --> C[📊 Data Modeling\nBusiness Metrics]
    C --> D[📈 Power BI\nDashboard Visualization]
    D --> E[💡 Business Insights\nDecision Support]
```

## 1️⃣ Problem Statement
Businesses generate massive sales data daily, making it difficult to identify customer behavior, revenue trends, and high-performing products without effective analytical tools.

## 2️⃣ Constraints & Challenges
* **Scalability:** Handling large datasets efficiently.
* **Data Quality:** Cleaning inconsistent and duplicated sales records.
* **Metric Definition:** Creating meaningful KPIs for decision-making.
* **Usability:** Presenting complex data insights in a user-friendly format.

## 3️⃣ Architecture & Design Decisions
* **Data Processing:** Used SQL for data extraction, transformation, and aggregation.
* **Visualization:** Built Power BI dashboards for interactive visualization.
* **Reporting:** Created KPI-focused reports for business stakeholders.
* **Analysis:** Implemented customer segmentation analysis.

## 4️⃣ Trade-Offs Considered
* **Power BI vs. Static Reports:** Power BI was selected over static reports because of its interactive filtering and drill-down capabilities, providing more value to stakeholders.
* **SQL vs. Spreadsheet Processing:** SQL-based transformations were chosen over spreadsheet-only processing to improve performance, reproducibility, and the ability to handle larger data volumes.

## 5️⃣ Implementation Highlights
* Analyzed **over 50,000 sales transactions**.
* Built **revenue and sales trend** dashboards.
* Created **customer purchasing behavior** analysis.
* Developed **product performance** reports.
* Designed **executive KPI** dashboards.

## 6️⃣ Impact & Results
* Identified key revenue-generating products.
* Provided actionable business insights.
* Improved visibility into customer purchasing patterns.
* Enabled data-driven business decision making.

## ⚡ Engineering Decisions
* **SQL Data Processing:** Chosen because it efficiently handles large datasets and complex aggregations.
* **Power BI Dashboarding:** Provides rich, interactive visualizations accessible to non-technical business users.
* **KPI-Driven Design:** Focuses stakeholder attention strictly on the most important business metrics.

## 🔥 Problems I Broke & Fixed

### "Inconsistent Revenue Calculations"
* **The Failure:** Revenue totals differed across multiple reports.
* **Diagnosis:** Duplicate transactions and missing values existed within the raw dataset.
* **The Fix:** Implemented SQL-based cleaning and validation procedures to filter duplicates and handle nulls.
* **Outcome:** Improved reporting accuracy and ensured dashboard consistency.

## 🚀 If I Had 2 More Weeks...
* **Machine Learning:** Implement predictive sales forecasting.
* **Real-time Data:** Transition to real-time dashboard updates.
* **Advanced Analytics:** Add customer recommendation analytics.
* **Monitoring:** Build automated anomaly detection for sales dips.
