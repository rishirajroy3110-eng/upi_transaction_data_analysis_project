USE upi_analytics;
GO

-- Fix for customer_master
ALTER TABLE customer_master 
ALTER COLUMN date_joined DATETIME;

-- Preemptive fix for upi_account_details so it doesn't fail later
ALTER TABLE upi_account_details 
ALTER COLUMN date_added DATETIME;

-- Preemptive fix for merchant_info so it doesn't fail later
ALTER TABLE merchant_info 
ALTER COLUMN onboard_date DATETIME;
GO