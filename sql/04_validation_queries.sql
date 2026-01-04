SELECT
    (SELECT COUNT(*) FROM source_customer) AS source_count,
    (SELECT COUNT(*) FROM target_customer) AS target_count;
SELECT s.customer_id
FROM source_customer s
LEFT JOIN target_customer t
ON s.customer_id = t.cust_id
WHERE t.cust_id IS NULL;
SELECT s.customer_id, s.balance, t.account_balance
FROM source_customer s
JOIN target_customer t
ON s.customer_id = t.cust_id
WHERE ROUND(s.balance,0) <> t.account_balance;
SELECT s.customer_id
FROM source_customer s
JOIN target_customer t
ON s.customer_id = t.cust_id
WHERE TIMESTAMPDIFF(YEAR, s.dob, CURDATE()) <> t.age;