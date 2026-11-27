-- Identify the most valuable merchants on the platform
SELECT TOP 5 
    m.merchant_name, 
    m.merchant_type, 
    COUNT(t.transaction_id) AS Successful_Transactions, 
    ROUND(SUM(t.amount), 2) AS Total_Revenue
FROM upi_transaction_history t
JOIN merchant_info m ON t.merchant_id = m.merchant_id
WHERE t.status = 'success'
GROUP BY m.merchant_name, m.merchant_type
ORDER BY Total_Revenue DESC;