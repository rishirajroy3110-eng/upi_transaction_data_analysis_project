-- Calculate which regions experience the highest percentage of fraud
WITH RegionalFraud AS (
    SELECT 
        c.region, 
        COUNT(t.transaction_id) AS Total_Txns, 
        SUM(CAST(t.fraud_flag AS INT)) AS Fraud_Txns -- Convert BIT to INT to sum them
    FROM upi_transaction_history t
    JOIN customer_master c ON t.customer_id = c.customer_id
    GROUP BY c.region
)
SELECT 
    region, 
    Total_Txns, 
    Fraud_Txns, 
    ROUND((CAST(Fraud_Txns AS FLOAT) / Total_Txns) * 100, 2) AS Fraud_Rate_Percentage
FROM RegionalFraud
ORDER BY Fraud_Rate_Percentage DESC;