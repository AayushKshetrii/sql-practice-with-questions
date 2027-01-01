# Day 11: Subqueries and Set Operations

1. **Scalar subquery:** Customer name, account_no, balance for accounts above the overall average balance, highest first.
2. **IN with subquery:** Customers holding at least one fixed account.
3. **NOT EXISTS:** Customers with no account.
4. **Subquery in FROM:** Each customer's account count and total balance; keep totals above 100000, highest first.
5. **Subquery in HAVING:** Account types whose average balance exceeds the overall average (2 decimals).
6. **Correlated subquery:** Accounts above the average balance of their own type. Explain why the subquery runs once per outer row.
