INSERT INTO target_customer
SELECT
    customer_id AS cust_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    TIMESTAMPDIFF(YEAR, dob, CURDATE()) AS age,
    CASE
        WHEN country = 'India' THEN 'IN'
        WHEN country = 'USA' THEN 'US'
        WHEN country = 'UK' THEN 'UK'
    END AS country_code,
    ROUND(balance, 0) AS account_balance,
    NOW()
FROM source_customer;