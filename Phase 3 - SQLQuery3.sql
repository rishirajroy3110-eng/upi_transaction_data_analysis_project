USE upi_analytics;
GO

-- Change feedback_text to NVARCHAR to accept Excel's Unicode formatting
ALTER TABLE customer_feedback_surveys 
ALTER COLUMN feedback_text NVARCHAR(MAX);

-- Apply the same fix to the fraud alerts table to prevent it from failing next
ALTER TABLE fraud_alert_history 
ALTER COLUMN remarks NVARCHAR(MAX);
GO