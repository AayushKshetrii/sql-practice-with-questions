# Day 10: Joins and Aggregation

## 1. INNER JOIN

Display each customer's `full_name`, `account_no`, `account_type`, and `balance`.

- Sort the result by `full_name`.
- Explain why account `A1015` is missing.

---

## 2. LEFT JOIN

Write two queries:

1. List all customers and their account numbers, including customers who have no account.
2. Find only the customers who have no account.

---

## 3. RIGHT JOIN

Using `customers RIGHT JOIN branches`, write two queries:

1. List every branch and its customers.
2. Find only branches that have no customers.

---

## 4. FULL OUTER JOIN

Find both kinds of unmatched records:

- Customers who do not have an account.
- Accounts that do not belong to a valid customer.

---

## 5. Three-Table Join

For active accounts, display:

- `branch_name`
- `full_name`
- `account_no`
- `balance`

Sort by `branch_name`, then by `balance` in descending order.

Explain why Kiran Joshi's account is missing.

---

## 6. Aggregates

For active accounts, calculate:

- `account_count`
- `total_balance`
- `average_balance`, rounded to `2` decimal places
- `minimum_balance`
- `maximum_balance`

---

## 7. COUNT Variations

From the `customers` table, return:

- `COUNT(*)`
- `COUNT(email)`
- `COUNT(DISTINCT email)`
- `COUNT(DISTINCT city)`

Explain the difference between the email counts.

Also find the oldest and newest `opened_on` dates in the `accounts` table.

---

## 8. GROUP BY

For each `account_type`, return:

- Account count
- Total balance
- Average balance, rounded to `2` decimal places

Sort by total balance in descending order.

---

## 9. WHERE vs HAVING

For active accounts, group by `branch_name` and `account_type`.

Return:

- Account count
- Total balance

Keep only groups whose total balance is greater than `50000`.

Comment on what `WHERE` filters and what `HAVING` filters.

---

## 10. Top 5 Branches

Find the top `5` branches by total active account balance.

For each branch, return:

- `branch_name`
- Distinct customer count
- Active account count
- Total active balance
- Average active balance, rounded to `2` decimal places
