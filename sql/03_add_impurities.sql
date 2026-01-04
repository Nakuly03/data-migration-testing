DELETE FROM target_customer WHERE cust_id % 50 = 0;
UPDATE target_customer
SET account_balance = account_balance + 500
WHERE cust_id % 30 = 0;