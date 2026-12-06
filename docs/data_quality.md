# Data Quality Report

## 1. Overview

This project uses an online retail dataset containing seven source tables:

- Categories
- Customers
- Addresses
- Products
- Orders
- Order Items
- Payments

The source data is extracted from Supabase PostgreSQL and loaded into a local PostgreSQL data warehouse.

The staging layer contains 7,565 records across the seven tables.

Data profiling was performed on the staging layer to identify missing values, duplicate records, unusual values, and inconsistent formatting before analytical transformations.

## 2. Data Quality Checks

The following checks were performed:

- Missing values (NULLs) in important columns.
- Duplicate customer IDs, emails, product IDs, SKUs, and product names.
- Inconsistent capitalization in customer names and order statuses.
- Zero and negative order amounts.
- Unusual transaction quantities.

## 3. Findings

### Customers

- Total records: 310.
- 15 customers have missing email addresses.
- 12 customers have missing phone numbers.
- 10 duplicate email groups were identified, affecting 20 customer records.
- 10 first names have inconsistent capitalization.
- No duplicate customer IDs were found.

### Products

- Total records: 48.
- 5 products have missing cost prices.
- No missing product IDs, names, category IDs, unit prices, or SKUs were found.
- No duplicate product IDs, SKUs, or product names were detected.

### Orders

- Total records: 1,500.
- 15 orders have zero total amounts.
- 1 order has a negative total amount of -5,500.
- The negative order contains an order item with quantity -1 and unit price 5,500.
- Inconsistent status capitalization was identified: `completed` and `Completed`.

The negative transaction may represent a product return or reversal, but its business meaning has not been confirmed.

## 4. Data Cleaning and Transformation

The Silver layer applies the following transformations:

### Customers
- `TRIM()` removes leading and trailing spaces from customer names and phone numbers.
- `LOWER(TRIM(email))` removes surrounding spaces and converts email addresses to lowercase.
- Missing email and phone values are preserved as NULL.
- Name capitalization is not standardized.

### Products
- `UPPER(TRIM(sku))` standardizes SKU formatting.
- `TRIM(product_name)` removes surrounding spaces from product names.
- Missing cost prices are preserved as NULL rather than replaced with zero.

### Orders and Other Tables
Other Silver models perform staging transformations. Unusual transactions, including zero and negative order amounts, should be retained until their business meaning is confirmed.

## 5. Data Quality Tests

The dbt project includes 26 data quality tests covering:

- `unique`
- `not_null`
- `relationships`
- `accepted_values`

The tests validate key constraints and relationships across the warehouse models.

The latest successful `dbt build` completed with:

- 14 models
- 1 seed
- 26 tests
- 7 sources

All 41 build operations passed without errors.

## 6. Known Limitations

- The business meaning of negative and zero-total orders has not been fully confirmed.
- Duplicate customer emails may represent shared email addresses or duplicate customer records.
- Missing product cost prices limit profitability analysis for affected products.
- Not every possible source-data anomaly has been investigated.
- Further business validation may be required before excluding or modifying unusual transactions.