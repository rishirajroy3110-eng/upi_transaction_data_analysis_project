USE upi_analytics;
GO

-- Change date_submitted to DATETIME so it accepts Excel's hidden time component
ALTER TABLE customer_feedback_surveys 
ALTER COLUMN date_submitted DATETIME;
GO