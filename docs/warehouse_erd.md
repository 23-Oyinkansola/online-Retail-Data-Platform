# Retail Data Warehouse Design

## Architecture

The warehouse follows the Medallion Architecture.

### Bronze Layer
Raw source data is extracted from Supabase and loaded into the
PostgreSQL staging schema using Python.

### Silver Layer
dbt creates cleaned and standardized views in the silver schema.

### Gold Layer
dbt creates analytical dimensions and fact tables in the gold schema.

## Star Schema

```mermaid
erDiagram
    DIM_CUSTOMERS ||--o{ FACT_SALES : customer
    DIM_PRODUCTS ||--o{ FACT_SALES : product
    DIM_CATEGORIES ||--o{ DIM_PRODUCTS : category
    DIM_DATE ||--o{ FACT_SALES : date
    DIM_CUSTOMERS ||--o{ FACT_PAYMENTS : customer

    DIM_CUSTOMERS {
        varchar customer_key PK
        bigint customer_id
        varchar full_name
        varchar email
    }

    DIM_PRODUCTS {
        varchar product_key PK
        bigint product_id
        varchar category_key FK
        varchar product_name
        numeric unit_price
    }

    DIM_CATEGORIES {
        varchar category_key PK
        integer category_id
        varchar category_name
    }

    DIM_DATE {
        integer date_key PK
        date full_date
        integer month
        integer quarter
        integer year
    }

    FACT_SALES {
        bigint order_item_id PK
        bigint order_id
        varchar customer_key FK
        varchar product_key FK
        varchar category_key FK
        integer date_key FK
        integer quantity
        numeric gross_sales
        numeric discount_amount
        numeric net_sales
    }

    FACT_PAYMENTS {
        bigint payment_id PK
        bigint order_id
        varchar customer_key FK
        integer date_key
        numeric amount
        varchar payment_method
        varchar payment_status
    }


## Fact Table Grain

### FACT_SALES
One row represents one order item within a customer order. This allows sales analysis at product, customer, category and date levels.

### FACT_PAYMENTS
One row represents one payment transaction. This supports payment performance analysis by payment method, status and customer.

## Surrogate Keys

Surrogate keys are generated using deterministic MD5 hashes of source identifiers. This provides consistent warehouse keys for customer, product and category dimensions.