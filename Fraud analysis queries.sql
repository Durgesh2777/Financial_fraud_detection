SELECT 
    COUNT(*) AS total_transactions,
    SUM(isfraud) AS total_frauds
FROM cleaned_fraud_data;


SELECT 
    type,
    COUNT(*) AS txn_count,
    SUM(isfraud) AS fraud_count
FROM cleaned_fraud_data
GROUP BY type
ORDER BY fraud_count DESC;


SELECT 
    hour_of_day,
    COUNT(*) AS txn_count,
    SUM(isfraud) AS fraud_count
FROM cleaned_fraud_data
GROUP BY hour_of_day
ORDER BY fraud_count DESC;


SELECT 
    risk_category,
    COUNT(*) AS txn_count,
    SUM(isfraud) AS fraud_count
FROM cleaned_fraud_data
GROUP BY risk_category
ORDER BY fraud_count DESC;



SELECT 
    nameorig,
    step,
    hour_of_day,
    type,
    amount,
    LAG(amount) OVER (PARTITION BY nameorig ORDER BY step) AS prev_amount,
    isfraud
FROM cleaned_fraud_data
WHERE isfraud = 1
ORDER BY step
LIMIT 15;