# Olist E-Commerce Analytics | Databricks Lakehouse Project

An end-to-end Brazilian E-Commerce Analytics project built using **Databricks, PySpark, SQL, Delta Lake and Medallion Architecture**. The project transforms raw e-commerce data into structured analytical models and interactive dashboards to evaluate business performance, customer behaviour, delivery operations and payment data quality.

## Project Overview

This project implements a Databricks Lakehouse solution using the Bronze, Silver and Gold Medallion Architecture.

The objective is to build a complete analytics workflow, from raw data ingestion and transformation to analytical modelling, SQL-based analysis and interactive business dashboards.

The project focuses on four business areas:

- Executive Sales Overview
- Product and Customer Analysis
- Delivery and Operations
- Payments and Data Quality

## Business Objectives

- Analyze e-commerce sales and order performance.
- Identify top-performing product categories.
- Understand customer distribution and repeat purchasing behaviour.
- Evaluate delivery performance across months and geographical regions.
- Analyze payment methods and installment patterns.
- Identify payment reconciliation issues and data-quality anomalies.
- Generate actionable business insights through interactive dashboards.

## Technology Stack

| Technology | Purpose |
|---|---|
| Databricks | Data engineering and analytics platform |
| Apache Spark / PySpark | Data processing and transformation |
| SQL | Analytical queries and business calculations |
| Delta Lake | Reliable analytical table storage |
| Unity Catalog | Data organization and governance |
| Databricks AI/BI Dashboards | Interactive business reporting |
| GitHub | Project version control and documentation |

## Dataset

**Source:** Brazilian E-Commerce Public Dataset by Olist.

The project uses datasets covering:

- Orders
- Order items
- Customers
- Products
- Payments
- Reviews
- Sellers
- Geolocation
- Product category translations

## Data Architecture — Medallion Architecture

### 1. Bronze Layer — Raw Data Ingestion

- Ingested source datasets into Databricks.
- Created Bronze Delta tables.
- Preserved raw source data for downstream processing.
- Performed initial dataset profiling.

### 2. Silver Layer — Data Cleaning and Transformation

- Standardized data types and timestamp fields.
- Handled missing and invalid values.
- Identified and removed duplicate geolocation records.
- Standardized ZIP-code prefixes.
- Created a ZIP-level geographical lookup table.
- Validated primary keys and referential integrity.
- Applied analytical corrections while retaining the raw Bronze layer.

### 3. Gold Layer — Analytical Data Modelling

Created analytical fact and dimension tables.

**Fact tables**
- `gold_fact_orders`
- `gold_fact_order_items`
- `gold_fact_payments`

**Dimension tables**
- `gold_dim_customers`
- `gold_dim_products`
- `gold_dim_sellers`
- `gold_dim_geography`

Additional reconciliation and analytical datasets were developed to support dashboard reporting.

## Dashboard Development

Four interactive dashboards were developed using Databricks AI/BI Dashboards.

### 1. Executive Overview

**Key metrics and analysis**
- Total product sales
- Total freight
- Orders with items
- Average product sales per order
- Monthly product sales trends
- Monthly order volume
- Monthly average product sales per order

![Executive Overview](dashboards/executive_overview.png)

### 2. Product & Customer Analysis

**Key metrics and analysis**
- Top 10 product categories by sales
- Order volume by product category
- Unique customers by state
- One-time and repeat customers
- Repeat customer rate
- Average orders per customer
- Customer purchase frequency

![Product and Customer Analysis](dashboards/product_customer_analysis_1.png)

![Product and Customer Analysis - Additional View](dashboards/product_customer_analysis_2.png)

### 3. Delivery & Operations

**Key metrics and analysis**
- Total orders and delivered orders
- Delivery completion rate
- Late delivery rate
- Cancellation rate
- Average delivery time
- Monthly late-delivery trends
- State-level delivery performance

![Delivery and Operations](dashboards/delivery_operations_1.png)

![Delivery and Operations - Additional View](dashboards/delivery_operations%202.png)

### 4. Payments & Data Quality

**Key metrics and analysis**
- Total payment value
- Valid payment records
- Zero-value payments
- Invalid installments
- Undefined payment types
- Payment method distribution
- Installment analysis
- Monthly payment value trends
- Order reconciliation results

![Payments and Data Quality](dashboards/payments_data_quality_1.png)

![Payments and Data Quality - Additional View](dashboards/payments_data_quality_2.png)

![Payments and Data Quality - Reconciliation](dashboards/payments_data_quality_3.png)

## Key Business Findings

The following findings are based on the dashboard reporting period: January 2017 – August 2018.

### Sales and Product Performance

- Total product sales: **R$13.54 million**.
- Total freight value: **R$2.24 million**.
- Health & Beauty and Watches & Gifts were among the leading product categories by sales.

### Customer Analysis

- Approximately **95.8K unique customers**.
- Repeat customer rate: **3.11%**.
- Customer purchasing frequency was strongly concentrated in one-time purchases.
- São Paulo had the largest customer concentration.

### Delivery Operations

- Total orders: **99,092**.
- Delivered orders: **96,211**.
- Delivery completion rate: **97.09%**.
- Late delivery rate: **8.13%**.
- Average delivery time: **12.54 days**.
- Cancellation rate: **0.59%**.

March 2018 recorded the highest late-delivery rate in the monthly delivery analysis.

### Payments and Data Quality

- Total payment value: approximately **R$15.94 million**.
- Credit cards represented the largest share of payment value.
- Order reconciliation rate: **98.95%**.
- Reconciled orders: **98,055**.
- Amount mismatches: **298**.
- Orders missing item records: **739**.

Order reconciliation compares aggregated payment values against item totals using a tolerance of R$0.01. Freight is excluded from this comparison.

## Analysis Period

All dashboard datasets use the following purchase-date window:

**January 1, 2017 – August 31, 2018**

Standard SQL filter:

```sql
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
```

## Repository Structure

```text
Olist-Ecommerce-Analytics/
│
├── notebooks/
│   ├── 01_Environment_Setup.ipynb
│   ├── 02_Data_Ingestion.ipynb
│   ├── 03_Data_Profiling.ipynb
│   ├── 04_Silver_Transformation.ipynb
│   └── 05_Gold_Data_Modeling.ipynb
│
├── dashboards/
│   ├── executive_overview.png
│   ├── product_customer_analysis_1.png
│   ├── product_customer_analysis_2.png
│   ├── delivery_operations_1.png
│   ├── delivery_operations 2.png
│   ├── payments_data_quality_1.png
│   ├── payments_data_quality_2.png
│   └── payments_data_quality_3.png
│
├── sql/
│   ├── executive_overview/
│   ├── product_customer_analysis/
│   ├── delivery_operations/
│   └── payments_data_quality/
│
└── README.md
```

## Project Outcomes

- Developed an end-to-end Lakehouse data pipeline.
- Implemented Bronze, Silver and Gold data layers.
- Created reusable fact and dimension tables.
- Applied data profiling, cleaning and data-quality validation.
- Developed SQL-based business analysis datasets.
- Built four interactive Databricks dashboards.
- Identified opportunities related to customer retention, delivery performance and payment reconciliation.

## Skills Demonstrated

Databricks | SQL | PySpark | Apache Spark | Delta Lake | Medallion Architecture | Data Ingestion | Data Cleaning | Data Profiling | Data Modelling | Data Quality | Business Intelligence | Dashboard Development | Business Analysis

## Future Enhancements

- Implement incremental data ingestion.
- Explore real-time streaming analytics.
- Add automated data-quality monitoring.
- Develop predictive delivery-delay models.
- Build customer segmentation and retention models.

## Author

**Gokul S**

Aspiring Data Analyst | SQL | Databricks | PySpark | Business Intelligence
