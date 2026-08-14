CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

CREATE TABLE IF NOT EXISTS sales (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    customer_type VARCHAR(20) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(5,2) NOT NULL,
    revenue DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL
);

-- Import data/sales_data.csv into this table using MySQL Workbench's
-- Table Data Import Wizard or your preferred CSV import method.
