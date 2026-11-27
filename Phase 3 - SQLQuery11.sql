-- Prove that users with poor feedback scores experienced high failure rates
SELECT 
    f.satisfaction_score, 
    COUNT(t.transaction_id) AS Total_Failed_Transactions,
    COUNT(DISTINCT f.customer_id) AS Unique_Customers_Affected
FROM customer_feedback_surveys f
JOIN upi_transaction_history t ON f.customer_id = t.customer_id
WHERE t.status = 'failed'
GROUP BY f.satisfaction_score
ORDER BY f.satisfaction_score ASC;