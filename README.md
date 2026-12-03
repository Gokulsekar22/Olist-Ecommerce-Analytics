# Olist-Ecommerce-Analytics
End-to-end Brazilian E-Commerce Analytics project using Databricks, PySpark, SQL and Lakehouse architecture.


# Olist E-Commerce Analytics | Databricks Lakehouse Project

## Project Overview

An end-to-end E-Commerce Analytics project built using the Databricks Lakehouse architecture. This project transforms raw Brazilian e-commerce data into structured analytical datasets and interactive dashboards to evaluate sales performance, customer purchasing behaviour, delivery operations and payment data quality.

The project follows a Medallion Architecture (Bronze, Silver and Gold) and uses SQL, PySpark and Delta tables for data processing and analytical modelling.

## Business Objectives

- Analyze overall e-commerce sales and order performance.
- Identify top-performing product categories.
- Understand customer distribution and repeat purchasing behaviour.
- Evaluate delivery performance across months and geographical regions.
- Analyze payment methods and installment patterns.
- Identify payment reconciliation issues and data-quality anomalies.
- Develop actionable business insights through dashboards.

## Technology Stack

| Technology | Purpose |
|---|---|
| Databricks | Data engineering and analytics platform |
| Apache Spark / PySpark | Data transformation and processing |
| SQL | Data querying and analytical calculations |
| Delta Lake | Reliable analytical table storage |
| Unity Catalog | Data organization and governance |
| Databricks AI/BI Dashboards | Interactive business reporting |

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

### Bronze Layer — Raw Data Ingestion

- Ingested the source datasets into Databricks.
- Created Bronze Delta tables.
- Preserved the raw source data for downstream processing.
- Performed initial dataset profiling.

### Silver Layer — Data Cleaning and Transformation

- Standardized data types and timestamp fields.
- Handled missing and invalid values.
- Identified and removed duplicate geolocation records.
- Standardized ZIP-code prefixes.
- Created a ZIP-level geographical lookup table.
- Validated primary keys and referential integrity.
- Preserved source-level data while applying analytical corrections.

### Gold Layer — Analytical Data Modelling

Created analytical fact and dimension tables:

**Fact tables**
- gold_fact_orders
- gold_fact_order_items
- gold_fact_payments

**Dimension tables**
- gold_dim_customers
- gold_dim_products
- gold_dim_sellers
- gold_dim_geography

Additional reconciliation and analytical datasets were developed to support reporting.

## Dashboard Development

Four interactive dashboards were developed using Databricks AI/BI Dashboards.

### 1. Executive Overview
- Total product sales
- Total freight
- Orders with items
- Average product sales per order
- Monthly product sales trend
- Monthly order volume
- Monthly average product sales per order

### 2. Product & Customer Analysis
- Top 10 product categories by sales
- Order volume by product category
- Unique customers by state
- One-time and repeat customers
- Repeat customer rate
- Average orders per customer
- Customer purchase frequency

### 3. Delivery & Operations
- Total orders and delivered orders
- Delivery completion rate
- Late delivery rate
- Cancellation rate
- Average delivery time
- Monthly late-delivery trends
- State-level delivery performance

### 4. Payments & Data Quality
- Total payment value
- Valid payment records
- Zero-value payments
- Invalid installments
- Undefined payment types
- Payment method distribution
- Installment analysis
- Monthly payment value trends
- Order reconciliation results

## Key Business Findings

### Sales and Product Performance
- Total product sales within the dashboard analysis window: R$13.54 million.
- Total freight value: R$2.24 million.
- Health & Beauty and Watches & Gifts were among the leading product categories by sales.

### Customer Analysis
- Approximately 95.8K unique customers.
- Repeat customer rate: 3.11%.
- Customer purchasing frequency was strongly concentrated in one-time purchases.
- São Paulo had the largest customer concentration.

### Delivery Operations
For the January 2017–August 2018 analysis window:
- Total orders: 99,092.
- Delivered orders: 96,211.
- Delivery completion rate: 97.09%.
- Late delivery rate: 8.13%.
- Average delivery time: 12.54 days.
- Cancellation rate: 0.59%.

March 2018 recorded the highest late-delivery rate in the previously validated monthly analysis.

### Payments and Data Quality
- Total payment value: approximately R$15.94 million.
- Credit cards represented the largest share of payment value.
- Order reconciliation rate: 98.95%.
- Reconciled orders: 98,055.
- Amount mismatches: 298.
- Orders missing item records: 739.

Reconciliation was performed using a tolerance of R$0.01 between aggregated payment values and item totals.

## Analysis Period

All dashboard datasets were aligned to the following purchase-date window:

**January 1, 2017 – August 31, 2018**

SQL filter convention:

```sql
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
```

## Project Outcomes

- Developed a multi-layer Lakehouse data pipeline.
- Created reusable Silver and Gold analytical tables.
- Applied data-quality checks and referential-integrity validation.
- Built fact and dimension models for business analysis.
- Developed four interactive analytical dashboards.
- Identified operational, customer-retention and payment-reconciliation opportunities.

## Skills Demonstrated

Databricks | SQL | PySpark | Apache Spark | Delta Lake | Medallion Architecture | Data Cleaning | Data Profiling | Data Modelling | Data Quality | Business Intelligence | Dashboard Development | Business Analysis

## Future Enhancements

- Implement incremental data ingestion.
- Explore real-time streaming analytics.
- Add automated data-quality monitoring.
- Develop predictive delivery-delay models.
- Build customer segmentation and retention models.

## Author

**Gokul S**

Aspiring Data Analyst | Databricks | SQL | PySpark | Business Intelligence
