CREATE DATABASE migration_project;
USE migration_project;
CREATE TABLE source_customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    country VARCHAR(50),
    balance DECIMAL(10,2),
    created_date DATE
);
CREATE TABLE target_customer (
    cust_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    country_code VARCHAR(5),
    account_balance DECIMAL(10,2),
    migrated_at DATETIME
);