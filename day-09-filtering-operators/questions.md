# Day 9: Filtering, Operators and Execution Order

## 1. Arithmetic Operators

For active saving accounts, display:

- `account_no`
- `balance`
- `5%` yearly interest
- Balance after a fee of `1500`
- Remainder when balance is divided by `1000`

Sort the results by `account_no`.

---

## 2. LIKE Operator

Write three separate queries to find:

1. Customer names that start with `R`.
2. Customer names that have `a` as the second letter.
3. Customer email addresses that end with `@mail.com`.

---

## 3. IN, BETWEEN, NOT, and <>

Write the following queries:

1. Saving or fixed accounts with balances from `10000` to `100000`, sorted from highest to lowest balance.
2. Customers who do not live in Kathmandu or Lalitpur.
3. Accounts whose status is not `active`.

Use `IN`, `BETWEEN`, `NOT`, and `<>` as appropriate.

---

## 4. NULL Values

Write queries to find:

1. Customers who have no email or no phone number.
2. Accounts whose balance is `NULL`.
3. Customers who have both an email and a phone number.

Explain why `WHERE email = NULL` returns no rows.

---

## 5. CASE WHEN

For every account, display:

- `account_no`
- `account_type`
- `balance`
- `balance_band`
- `status_label`

Create the calculated columns using these rules:

| `balance_band` | Rule |
|---|---|
| `High` | Balance is at least `100000` |
| `Medium` | Balance is at least `20000` |
| `Low` | Balance is greater than `0` |
| `Zero or unknown` | All other balances |

| `status_label` | Rule |
|---|---|
| `Open` | Status is `active` |
| `Needs follow-up` | Status is `dormant` |
| `Closed` | Any other status |

---

## 6. Alias in WHERE

First run:

```sql
SELECT account_no,
       balance * 0.05 AS interest
FROM banking.accounts
WHERE interest > 3000;
```

Copy the error shown by the database, then fix the query by repeating the calculation in the `WHERE` clause. Sort the results by `interest` in descending order.

Explain why the column alias cannot be used in `WHERE`.

---

## 7. Execution Order

Count active customers in each city.

- Keep only cities with at least `2` active customers.
- Sort by active customer count in descending order.
- Use city name as the tie-breaker.
- Return only the top `3` cities.

Number the clauses in their SQL execution order from `1` to `7`.

Also try:

```sql
HAVING active_customers >= 2
```

and note what happens.

---

## 8. Sanity Checks

Using the `banking` database, write queries to:

1. Count rows in `branches`, `customers`, `accounts`, and `transactions`.
2. Find transactions with a `NULL` amount or an amount less than or equal to `0`.
3. Find accounts with a `NULL` balance or a negative balance.
4. Find transactions dated in the future.

---

## 9. Orphaned Keys

Write queries to find:

1. Customers with no matching branch.
2. Accounts with a nonexistent `customer_id`.
3. Transactions with a nonexistent `account_no`.

---

## 10. Data-Quality Report

Create two separate reports:

1. Duplicate transactions based on `account_no`, `txn_date`, `txn_type`, and `amount`.
2. Email addresses that are shared by multiple customers.

Finally, return one summary row containing:

- `total_customers`
- `missing_email`
- `missing_phone`
- `missing_branch`
- `inactive`
