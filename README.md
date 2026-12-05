# Retail Analytics – End-to-End dbt Data Warehouse

## 1. Project Overview

An end-to-end retail analytics data warehouse built using PostgreSQL, Python, Docker and dbt.

The project transforms raw e-commerce transaction data into analytics-ready dimensional models to support business performance analysis.

## 2. Business Objectives

The data warehouse supports analysis of:

- Revenue and order performance
- Product and category performance
- Seller performance
- Customer purchasing behavior
- Payment and delivery performance
- Customer review

## 3. Tech Stack

- **Database:** PostgreSQL
- **Transformation:** dbt Core
- **Data Ingestion:** Python, Pandas, SQLAlchemy
- **Environment:** Docker, Docker Compose
- **Data Modeling:** Star Schema

## 4. Data Architecture

CSV → Python Ingestion → PostgreSQL Raw → dbt Staging → Intermediate → Marts

## 5. Data Modeling

### Fact Tables
- `fct_orders`: One row per order.
- `fct_order_items`: One row per order item.

### Dimension Tables
- `dim_customers`
- `dim_products`
- `dim_sellers`
- `dim_date`

## 6. Data Quality

The project implements:
- Not-null and unique tests
- Referential integrity tests
- Accepted values tests
- Custom grain validation
- Order value reconciliation
- Non-negative transaction value checks

## 7. Advanced dbt Features

- Incremental models
- Snapshots for historical tracking
- Reusable macros
- Seeds for reference mappings
- Custom singular tests

## 8. How to Run

1. Clone the repository.
2. Configure environment variables using `.env.example`.
3. Download the Olist dataset and place CSV files in `data/raw_csv/`.
4. Start PostgreSQL and dbt containers.
5. Run the Python ingestion script.
6. Execute dbt models and tests.
