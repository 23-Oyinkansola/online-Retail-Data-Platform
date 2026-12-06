-- =====================================================
-- ONLINE RETAIL DATA WAREHOUSE
-- Warehouse Schema Definition
-- =====================================================

-- Create warehouse schemas
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;


-- =====================================================
-- 1. CATEGORIES
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.categories (
    category_id INTEGER,
    category_name TEXT,
    description TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);


-- =====================================================
-- 2. CUSTOMERS
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.customers (
    customer_id BIGINT,
    first_name TEXT,
    last_name TEXT,
    email TEXT,
    phone TEXT,
    signup_date DATE,
    is_active BOOLEAN,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);


-- =====================================================
-- 3. ADDRESSES
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.addresses (
    address_id BIGINT,
    customer_id BIGINT,
    address_type TEXT,
    address_line TEXT,
    city TEXT,
    state TEXT,
    country TEXT,
    postal_code TEXT,
    is_default BOOLEAN,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);


-- =====================================================
-- 4. PRODUCTS
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.products (
    product_id BIGINT,
    category_id INTEGER,
    sku TEXT,
    product_name TEXT,
    unit_price NUMERIC,
    cost_price NUMERIC,
    is_active BOOLEAN,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);


-- =====================================================
-- 5. ORDERS
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.orders (
    order_id BIGINT,
    customer_id BIGINT,
    shipping_address_id BIGINT,
    order_date TIMESTAMP,
    status TEXT,
    total_amount NUMERIC,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);


-- =====================================================
-- 6. ORDER ITEMS
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.order_items (
    order_item_id BIGINT,
    order_id BIGINT,
    product_id BIGINT,
    quantity INTEGER,
    unit_price NUMERIC,
    discount_pct NUMERIC,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);


-- =====================================================
-- 7. PAYMENTS
-- =====================================================

CREATE TABLE IF NOT EXISTS staging.payments (
    payment_id BIGINT,
    order_id BIGINT,
    payment_method TEXT,
    payment_status TEXT,
    amount NUMERIC,
    transaction_ref TEXT,
    paid_at TIMESTAMP,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);