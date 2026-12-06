# Online Retail Data Platform

An end-to-end data engineering project that extracts online retail data from a PostgreSQL source, loads it into a local data warehouse, transforms it using dbt, and prepares analytical datasets for business reporting.

## Project Overview

The goal of this project is to build a data platform that turns raw online retail data into structured, reliable, and analytics-ready information.

The platform uses Python for data extraction and loading, PostgreSQL as the data warehouse, and dbt for data transformation, testing, and documentation.

## Architecture


The platform follows a Bronze, Silver, and Gold data architecture.

```mermaid
flowchart TD
    A["Supabase PostgreSQL<br/>Source  Database"]
    B["Python Pipeline<br/>Extract and Load"]
    C[("PostgreSQL Warehouse<br/>retail_dw")]
    D["Bronze Layer<br/>staging schema"]
    E["Silver Layer<br/>silver schema"]
    F["Gold Layer<br/>gold schema"]
    G["SQL Business Analysis"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
```




### Data Flow

1. **Source:** Retail data is stored in a Supabase PostgreSQL database.
2. **Extraction:** Python connects to the source database and extracts data from seven tables.
3. **Loading:** Extracted data is loaded into the local PostgreSQL warehouse.
4. **Bronze Layer:** Raw source data is stored in the `staging` schema.
5. **Silver Layer:** dbt cleans and standardizes the data.
6. **Gold Layer:** dbt creates analytical dimensions, fact tables, and customer lifetime value models.
7. **Analysis:** SQL queries answer business questions using the Gold layer.

## Technology Stack

- Python
- PostgreSQL
- Supabase
- SQLAlchemy
- Pandas
- dbt Core
- dbt-postgres
- Git and GitHub
- pgAdmin

## Warehouse Design

The warehouse follows a dimensional modelling approach.

### Data Layers

| Layer | Schema | Purpose |
|---|---|---|
| Bronze | `staging` | Stores extracted source data |
| Silver | `silver` | Contains cleaned and standardized data |
| Gold | `gold` | Contains analytical dimensions and facts |

### Gold Models

**Dimensions**
- `dim_customers`
- `dim_products`
- `dim_categories`
- `dim_date`

**Fact Tables**
- `fact_sales`
- `fact_payments`

**Additional Analytical Model**
- `customer_lifetime_value`

### Fact Table Grain

- `fact_sales`: One record per order item.
- `fact_payments`: One record per payment.

Surrogate keys are generated using deterministic MD5 hashes of source identifiers.

See [Warehouse ERD](docs/warehouse_erd.md) for the detailed warehouse relationships.

## Source Tables

The pipeline extracts seven source tables:

- categories
- customers
- addresses
- products
- orders
- order_items
- payments

## Project Structure

```text
online-retail-python/
├── dbt_project/
│   └── online_retail_dbt/
│       ├── models/
│       │   ├── bronze/
│       │   ├── silver/
│       │   └── gold/
│       ├── seeds/
│       ├── tests/
│       └── dbt_project.yml
├── docs/
│   ├── architecture.png
│   ├── warehouse_erd.md
│   └── data_quality.md
├── sql/
│   └── analysis_queries.sql
├── src/
│   ├── config.py
│   ├── db.py
│   ├── extract.py
│   ├── load.py
│   ├── logger.py
│   └── main.py
├── tests/
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## Getting Started

### Prerequisites

- Python 3.12
- PostgreSQL
- Access to the Supabase source database
- dbt Core and the PostgreSQL adapter

### 1. Clone the Repository

```bash
git clone <your-github-repository-url>
cd online-retail-python
```

### 2. Create a Virtual Environment

```bash
python3.12 -m venv .venv
source .venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure Environment Variables

Create your environment file:

```bash
cp .env.example .env
```

Update `.env` with the required source and warehouse database connection settings.

Never commit your actual `.env` file or database credentials.

### 5. Prepare the Warehouse

Create a PostgreSQL database named:

```text
retail_dw
```

Create the `staging` schema and the required staging tables using the warehouse DDL provided in the project.

Configure your dbt profile to connect to the warehouse database.

## Running the Pipeline

Run the Python extraction and loading pipeline from the project root:

```bash
python -m src.main
```

The pipeline extracts source data and loads it into the warehouse staging layer.

Pipeline execution logs are written to the `logs/` directory.

## Running dbt

Navigate to the dbt project:

```bash
cd dbt_project/online_retail_dbt
```

Check the warehouse connection:

```bash
dbt debug
```

Load the seed data:

```bash
dbt seed
```

Build the models and run their associated tests:

```bash
dbt build
```

Run tests separately:

```bash
dbt test
```

Generate dbt documentation:

```bash
dbt docs generate
```

Serve the documentation locally:

```bash
dbt docs serve
```

## Business Analysis

The Gold layer supports five business questions:

1. **Monthly Revenue:** How does monthly revenue compare with the previous month?
2. **Top Products:** Which five products generate the highest revenue in each category?
3. **Customer Lifetime Value:** Which customers generate the most revenue, and how are they segmented?
4. **Payment Performance:** What is the payment success rate for each payment method?
5. **Customer Retention:** How many new and returning customers do we have each month?

The SQL analysis is available in `sql/analysis_queries.sql`.

## Data Quality and Testing

Data cleaning and standardization are performed in the Silver layer.

The dbt project includes tests for:

- Not-null constraints
- Unique identifiers
- Referential integrity
- Accepted values

The project also includes a data quality report documenting identified data issues and their treatment.

See [Data Quality Report](docs/data_quality.md).

## Validation Results

The following row counts were verified during pipeline validation:

| Table | Records |
|---|---:|
| `staging.order_items` | 3,651 |
| `silver.stg_order_items` | 3,651 |
| `gold.fact_sales` | 3,651 |
| `gold.fact_payments` | 1,583 |

The dbt build completed successfully with 41 passing resources, including 26 data tests.

## Learning Outcomes

This project demonstrates practical experience with:

- Building Python-based data ingestion pipelines.
- Connecting to PostgreSQL databases.
- Designing a dimensional data warehouse.
- Implementing Bronze, Silver, and Gold data layers.
- Transforming data with dbt.
- Implementing incremental models.
- Writing SQL analytical queries.
- Applying data quality tests.
- Documenting data lineage and warehouse architecture.

## Author

**Solomon**

Backend Engineer | Data Engineering Learner


