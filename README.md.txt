# Product Performance SQL Report

## Overview
This SQL Server query generates a **product performance report** by aggregating transactional sales data into meaningful business metrics.  
It is designed to support product evaluation, revenue analysis, customer reach assessment, and performance segmentation.

The query transforms raw sales transactions into a **product-level analytical dataset** suitable for dashboards, reporting, and strategic decision-making.

## Data Sources
- **gold.fact_sales**
  - Transactional sales data (orders, revenue, quantities)
- **gold.dim_products**
  - Product attributes such as name, category, subcategory, and cost

## Output Grain
- **One row per product**

## Key Metrics Produced
- Total revenue per product
- Number of unique customers
- Number of orders
- Quantity sold
- First and last sale dates
- Product lifespan and recency
- Average Order Revenue (AOR)
- Average Monthly Revenue (AMR)

## Product Segmentation
Products are categorized into performance tiers based on total sales:
- **High-performers**
- **Mid-Range**
- **Low-Performers**

## Use Cases
- Product portfolio analysis
- Revenue concentration analysis
- Inventory and pricing strategy
- Executive and BI dashboards

## Notes
- The query uses Common Table Expressions (CTEs) for clarity and maintainability.
- No data is modified; the query is read-only and safe for analytics use.
