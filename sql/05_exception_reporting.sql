CREATE TABLE migration_exceptions (
    customer_id INT,
    issue_type VARCHAR(50),
    source_value VARCHAR(100),
    target_value VARCHAR(100)
);
INSERT INTO migration_exceptions
SELECT
    s.customer_id,
    'Balance Mismatch',
    s.balance,
    t.account_balance
FROM source_customer s
JOIN target_customer t
ON s.customer_id = t.cust_id
WHERE ROUND(s.balance,0) <> t.account_balance;
INSERT INTO migration_exceptions
SELECT
    s.customer_id,
    'Missing Record',
    'Present in Source',
    'Missing in Target'
FROM source_customer s
LEFT JOIN target_customer t
ON s.customer_id = t.cust_id
WHERE t.cust_id IS NULL;