USE upi_analytics;
GO

-- Analyze overall platform health by calculating total volume and count per status
SELECT 
    status, 
    COUNT(transaction_id) AS Total_Transactions, 
    ROUND(SUM(amount), 2) AS Total_Volume_INR
FROM upi_transaction_history
GROUP BY status
ORDER BY Total_Volume_INR DESC;