-- Create the main database (Run this first, then ensure you are using it)
CREATE DATABASE upi_analytics;
GO

USE upi_analytics;
GO

-- 1. Customer Master Table
CREATE TABLE customer_master (
    customer_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100),
    mobile_number VARCHAR(15),
    age INT,
    gender VARCHAR(20),
    region VARCHAR(50),
    date_joined DATE,
    is_business_user BIT, -- MSSQL uses BIT for Boolean (1=True, 0=False)
    risk_score FLOAT
);

-- 2. Device Info Table
CREATE TABLE device_info (
    device_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    device_type VARCHAR(50),
    app_version VARCHAR(20),
    is_rooted BIT, 
    last_active DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id)
);

-- 3. UPI Account Details Table
CREATE TABLE upi_account_details (
    upi_id VARCHAR(100) PRIMARY KEY,
    customer_id VARCHAR(50),
    bank_name VARCHAR(100),
    account_type VARCHAR(50),
    date_added DATE,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id)
);

-- 4. Merchant Info Table
CREATE TABLE merchant_info (
    merchant_id VARCHAR(50) PRIMARY KEY,
    merchant_name VARCHAR(100),
    merchant_type VARCHAR(50),
    region VARCHAR(50),
    onboard_date DATE,
    risk_score FLOAT
);

-- 5. UPI Transaction History Table
CREATE TABLE upi_transaction_history (
    transaction_id VARCHAR(50) PRIMARY KEY,
    upi_id VARCHAR(100),
    customer_id VARCHAR(50),
    timestamp DATETIME,
    amount FLOAT,
    transaction_type VARCHAR(50),
    merchant_id VARCHAR(50) NULL, -- Nullable for P2P transfers
    counterparty_upi VARCHAR(100),
    status VARCHAR(50),
    device_id VARCHAR(50),
    device_type VARCHAR(50),
    channel VARCHAR(50),
    fraud_flag BIT,
    reversal_flag BIT,
    failure_reason VARCHAR(100),
    FOREIGN KEY (upi_id) REFERENCES upi_account_details(upi_id),
    FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id),
    FOREIGN KEY (merchant_id) REFERENCES merchant_info(merchant_id),
    FOREIGN KEY (device_id) REFERENCES device_info(device_id)
);

-- 6. Customer Feedback Surveys Table
CREATE TABLE customer_feedback_surveys (
    feedback_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    date_submitted DATE,
    feedback_text VARCHAR(MAX), -- MSSQL prefers VARCHAR(MAX) over TEXT
    satisfaction_score INT,
    issue_type VARCHAR(50),
    resolved BIT,
    FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id)
);

-- 7. Fraud Alert History Table
CREATE TABLE fraud_alert_history (
    alert_id VARCHAR(50) PRIMARY KEY,
    transaction_id VARCHAR(50),
    alert_type VARCHAR(50),
    alert_date DATETIME,
    resolved BIT,
    resolution_date DATETIME NULL, -- Nullable for unresolved alerts
    remarks VARCHAR(MAX),
    FOREIGN KEY (transaction_id) REFERENCES upi_transaction_history(transaction_id)
);
GO