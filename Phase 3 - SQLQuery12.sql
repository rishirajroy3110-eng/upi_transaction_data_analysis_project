-- Find the single largest transaction made by each customer
WITH RankedTransactions AS (
    SELECT 
        customer_id,
        transaction_id,
        amount,
        timestamp,
        ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY amount DESC) as Rank_Num
    FROM upi_transaction_history
    WHERE status = 'success'
)
SELECT 
    customer_id, 
    transaction_id, 
    amount AS Max_Transaction_Amount, 
    timestamp
FROM RankedTransactions
WHERE Rank_Num = 1;