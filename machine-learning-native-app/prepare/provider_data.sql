-- provider_data.sql
-- Create sample ML datasets for demonstration

USE ROLE ACCOUNTADMIN;

-- Create demo database for ML datasets
CREATE DATABASE IF NOT EXISTS ML_DEMO_DB;
CREATE SCHEMA IF NOT EXISTS ML_DEMO_DB.SAMPLE_DATA;
CREATE SCHEMA IF NOT EXISTS ML_DEMO_DB.ML_MODELS;
CREATE SCHEMA IF NOT EXISTS ML_DEMO_DB.PREDICTIONS;
CREATE SCHEMA IF NOT EXISTS ML_DEMO_DB.ML_FEATURES;

-- Customer demographics and transaction data for training
CREATE OR REPLACE TABLE ML_DEMO_DB.SAMPLE_DATA.CUSTOMER_DATA (
    customer_id INTEGER,
    customer_tenure INTEGER,
    age INTEGER,
    gender VARCHAR(10),
    location VARCHAR(50),
    transaction_amount FLOAT,
    transaction_frequency INTEGER,
    category_preference VARCHAR(20),
    customer_lifetime_value FLOAT,
    date_column DATE
);

-- Insert realistic sample data for ML training
INSERT INTO ML_DEMO_DB.SAMPLE_DATA.CUSTOMER_DATA VALUES
(1, 24, 35, 'Female', 'New York', 150.75, 8, 'Electronics', 3500.00, '2023-01-15'),
(2, 18, 42, 'Male', 'California', 89.50, 12, 'Clothing', 2800.00, '2023-02-20'),
(3, 36, 29, 'Female', 'Texas', 220.30, 6, 'Home & Garden', 4200.00, '2023-01-10'),
(4, 12, 51, 'Male', 'Florida', 95.80, 15, 'Sports', 2100.00, '2023-03-05'),
(5, 48, 33, 'Female', 'Illinois', 310.25, 4, 'Electronics', 5800.00, '2023-01-25'),
(6, 6, 28, 'Male', 'Ohio', 45.60, 20, 'Books', 1200.00, '2023-04-12'),
(7, 30, 39, 'Female', 'Michigan', 180.90, 9, 'Clothing', 3900.00, '2023-02-08'),
(8, 15, 45, 'Male', 'Pennsylvania', 125.40, 11, 'Electronics', 2900.00, '2023-03-18'),
(9, 42, 31, 'Female', 'Georgia', 275.15, 5, 'Home & Garden', 4800.00, '2023-01-30'),
(10, 9, 26, 'Male', 'North Carolina', 65.75, 18, 'Sports', 1600.00, '2023-04-22'),
(11, 21, 37, 'Female', 'New Jersey', 195.60, 7, 'Electronics', 3200.00, '2023-02-14'),
(12, 33, 48, 'Male', 'Virginia', 145.80, 10, 'Clothing', 3100.00, '2023-03-25'),
(13, 39, 34, 'Female', 'Washington', 260.45, 6, 'Home & Garden', 4500.00, '2023-01-20'),
(14, 3, 23, 'Male', 'Arizona', 35.90, 25, 'Books', 800.00, '2023-05-08'),
(15, 27, 41, 'Female', 'Massachusetts', 175.25, 8, 'Electronics', 3400.00, '2023-02-28');

-- Sales forecasting dataset
CREATE OR REPLACE TABLE ML_DEMO_DB.SAMPLE_DATA.SALES_DATA (
    date_column DATE,
    product_category VARCHAR(30),
    sales_amount FLOAT,
    units_sold INTEGER,
    promotional_flag INTEGER,
    season VARCHAR(10)
);

INSERT INTO ML_DEMO_DB.SAMPLE_DATA.SALES_DATA VALUES
('2023-01-01', 'Electronics', 15000.50, 75, 0, 'Winter'),
('2023-01-02', 'Electronics', 18200.25, 91, 1, 'Winter'),
('2023-01-03', 'Clothing', 12500.75, 125, 0, 'Winter'),
('2023-01-04', 'Home & Garden', 8900.30, 45, 0, 'Winter'),
('2023-01-05', 'Electronics', 22100.80, 110, 1, 'Winter'),
('2023-01-06', 'Sports', 7650.45, 85, 0, 'Winter'),
('2023-01-07', 'Clothing', 14200.60, 142, 0, 'Winter'),
('2023-01-08', 'Electronics', 19800.90, 99, 0, 'Winter'),
('2023-01-09', 'Home & Garden', 10500.25, 52, 1, 'Winter'),
('2023-01-10', 'Sports', 9200.70, 92, 0, 'Winter');

-- Product recommendation dataset
CREATE OR REPLACE TABLE ML_DEMO_DB.SAMPLE_DATA.PRODUCT_INTERACTIONS (
    customer_id INTEGER,
    product_id VARCHAR(20),
    interaction_type VARCHAR(15),
    rating FLOAT,
    purchase_flag INTEGER,
    interaction_date DATE
);

INSERT INTO ML_DEMO_DB.SAMPLE_DATA.PRODUCT_INTERACTIONS VALUES
(1, 'PROD_001', 'view', 0.0, 0, '2023-01-15'),
(1, 'PROD_002', 'purchase', 4.5, 1, '2023-01-16'),
(2, 'PROD_003', 'view', 0.0, 0, '2023-02-20'),
(2, 'PROD_001', 'purchase', 4.0, 1, '2023-02-21'),
(3, 'PROD_004', 'cart_add', 0.0, 0, '2023-01-10'),
(3, 'PROD_004', 'purchase', 5.0, 1, '2023-01-11'),
(4, 'PROD_005', 'view', 0.0, 0, '2023-03-05'),
(5, 'PROD_002', 'purchase', 4.2, 1, '2023-01-25'),
(6, 'PROD_006', 'view', 0.0, 0, '2023-04-12'),
(7, 'PROD_003', 'purchase', 3.8, 1, '2023-02-08');

-- Create test data for predictions (new customers without CLV)
CREATE OR REPLACE TABLE ML_DEMO_DB.SAMPLE_DATA.NEW_CUSTOMER_DATA (
    customer_id INTEGER,
    customer_tenure INTEGER,
    age INTEGER,
    gender VARCHAR(10),
    location VARCHAR(50),
    transaction_amount FLOAT,
    transaction_frequency INTEGER,
    category_preference VARCHAR(20),
    date_column DATE,
    -- Note: No customer_lifetime_value for predictions
    numeric_column FLOAT,
    category_column VARCHAR(20)
);

INSERT INTO ML_DEMO_DB.SAMPLE_DATA.NEW_CUSTOMER_DATA VALUES
(101, 3, 32, 'Male', 'Colorado', 125.80, 7, 'Electronics', '2023-05-01', 125.80, 'standard'),
(102, 8, 27, 'Female', 'Nevada', 95.40, 12, 'Clothing', '2023-05-02', 95.40, 'high_value'),
(103, 1, 45, 'Male', 'Oregon', 200.60, 3, 'Home & Garden', '2023-05-03', 200.60, 'premium'),
(104, 15, 38, 'Female', 'Utah', 155.25, 9, 'Sports', '2023-05-04', 155.25, 'standard'),
(105, 2, 29, 'Male', 'Idaho', 75.90, 15, 'Books', '2023-05-05', 75.90, 'standard');

-- Grant necessary privileges for app testing
GRANT USAGE ON DATABASE ML_DEMO_DB TO ROLE PUBLIC;
GRANT USAGE ON ALL SCHEMAS IN DATABASE ML_DEMO_DB TO ROLE PUBLIC;
GRANT SELECT ON ALL TABLES IN DATABASE ML_DEMO_DB TO ROLE PUBLIC;
GRANT CREATE SCHEMA ON DATABASE ML_DEMO_DB TO ROLE PUBLIC;
GRANT CREATE TABLE ON ALL SCHEMAS IN DATABASE ML_DEMO_DB TO ROLE PUBLIC;

-- Create sample warehouse for testing
CREATE WAREHOUSE IF NOT EXISTS ML_DEMO_WH 
  WITH WAREHOUSE_SIZE = 'X-SMALL' 
  AUTO_SUSPEND = 60 
  AUTO_RESUME = TRUE;

GRANT USAGE ON WAREHOUSE ML_DEMO_WH TO ROLE PUBLIC;
