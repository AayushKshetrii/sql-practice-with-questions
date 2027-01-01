-- Task 1
SELECT c.full_name,
       a.account_no,
       a.account_type,
       a.balance
FROM banking.customers AS c
INNER JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
ORDER BY c.full_name;

-- A1015 is missing because its customer_id is C999, and C999 does not exist in customers.


-- Task 2
-- 2.1: all customers and their accounts
SELECT c.full_name,
       a.account_no
FROM banking.customers AS c
LEFT JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
ORDER BY c.full_name, a.account_no;

-- 2.2: customers with no account
SELECT c.full_name,
       c.customer_id
FROM banking.customers AS c
LEFT JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
WHERE a.account_no IS NULL;


-- Task 3
-- 3.1: every branch and its customers
SELECT b.branch_name,
       c.full_name
FROM banking.customers AS c
RIGHT JOIN banking.branches AS b
  ON c.branch_id = b.branch_id
ORDER BY b.branch_name, c.full_name;

-- 3.2: branches with no customers
SELECT b.branch_name
FROM banking.customers AS c
RIGHT JOIN banking.branches AS b
  ON c.branch_id = b.branch_id
WHERE c.customer_id IS NULL;


-- Task 4
SELECT c.customer_id,
       c.full_name,
       a.account_no
FROM banking.customers AS c
FULL OUTER JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
WHERE c.customer_id IS NULL
   OR a.account_no IS NULL;


-- Task 5
SELECT b.branch_name,
       c.full_name,
       a.account_no,
       a.balance
FROM banking.branches AS b
JOIN banking.customers AS c
  ON b.branch_id = c.branch_id
JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
WHERE a.status = 'active'
ORDER BY b.branch_name, a.balance DESC;

-- Kiran Joshi's account is missing because his branch_id is NULL.
-- The inner join from branches to customers cannot match him to a branch.


-- Task 6
SELECT COUNT(*) AS account_count,
       SUM(balance) AS total_balance,
       ROUND(AVG(balance), 2) AS average_balance,
       MIN(balance) AS minimum_balance,
       MAX(balance) AS maximum_balance
FROM banking.accounts
WHERE status = 'active';


-- Task 7
SELECT COUNT(*) AS total_customers,
       COUNT(email) AS customers_with_email,
       COUNT(DISTINCT email) AS distinct_emails,
       COUNT(DISTINCT city) AS distinct_cities
FROM banking.customers;

-- COUNT(*) counts all rows.
-- COUNT(email) skips NULL and counts 10 email values.
-- COUNT(DISTINCT email) counts 9 unique emails because Ram Thapa and Ramesh Thapa share ram@mail.com.
-- COUNT(DISTINCT city) counts 5 unique cities.

SELECT MIN(opened_on) AS oldest_opened_on,
       MAX(opened_on) AS newest_opened_on
FROM banking.accounts;


-- Task 8
SELECT account_type,
       COUNT(*) AS account_count,
       SUM(balance) AS total_balance,
       ROUND(AVG(balance), 2) AS average_balance
FROM banking.accounts
GROUP BY account_type
ORDER BY total_balance DESC;


-- Task 9
SELECT b.branch_name,
       a.account_type,
       COUNT(*) AS account_count,
       SUM(a.balance) AS total_balance
FROM banking.branches AS b
JOIN banking.customers AS c
  ON b.branch_id = c.branch_id
JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
WHERE a.status = 'active'
GROUP BY b.branch_name, a.account_type
HAVING SUM(a.balance) > 50000
ORDER BY b.branch_name, a.account_type;

-- WHERE filters individual active-account rows before grouping.
-- HAVING filters grouped results after SUM(balance) is calculated.


-- Task 10
SELECT b.branch_name,
       COUNT(DISTINCT c.customer_id) AS distinct_customers,
       COUNT(*) AS active_accounts,
       SUM(a.balance) AS total_active_balance,
       ROUND(AVG(a.balance), 2) AS average_active_balance
FROM banking.branches AS b
JOIN banking.customers AS c
  ON b.branch_id = c.branch_id
JOIN banking.accounts AS a
  ON c.customer_id = a.customer_id
WHERE a.status = 'active'
GROUP BY b.branch_name
ORDER BY total_active_balance DESC
LIMIT 5;
