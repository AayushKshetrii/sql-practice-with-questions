--Task 1

select 
	account_no , 
	balance ,
	balance * 0.05 as yearly_interest,
	balance - 1500 as after_fee,
	balance % 1000 as remainder_100
from banking.accounts 
where account_type = 'saving' and status = 'active'
order by account_no;
-- A1001	47250.00	2362.5000	45750.00	250.00
-- A1004	8400.00	420.0000	6900.00	400.00
-- A1005	70350.00	3517.5000	68850.00	350.00
-- A1008	102900.00	5145.0000	101400.00	900.00
-- A1009	12000.00	600.0000	10500.00	0.00
-- A1011	56000.00	2800.0000	54500.00	0.00
-- A1014	5000.00	250.0000	3500.00	0.00
-- A1015	25000.00	1250.0000	23500.00	0.00


--Task2 
select full_name from banking.customers
where full_name like 'R%';


-- Ram Thapa
-- Ramesh Thapa

select full_name from banking.customers 
where full_name like '_a%';

-- Ram Thapa
-- Hari Karki
-- Ramesh Thapa
-- Manish Lama

select full_name from banking.customers 
where email like '%@mail.com'

-- Ram Thapa
-- Sita Sharma
-- Hari Karki
-- Gita Rai
-- Anita Gurung
-- Suman Adhikari
-- Puja Magar
-- Ramesh Thapa
-- Sunita KC
-- Manish Lama

--Task 3

--first query
select * 
from banking.accounts 
where account_type in ('saving', 'fixed')
and balance between 10000 and 100000
order by balance desc ;

--output
-- A1005	C104	saving	70350.00	active	2019-01-20
-- A1011	C109	saving	56000.00	active	2021-09-12
-- A1001	C101	saving	47250.00	active	2016-03-10
-- A1015	C999	saving	25000.00	active	2023-05-05
-- A1009	C108	saving	12000.00	active	2024-02-29
-- A1013	C110	saving	12000.00	dormant	2020-12-15

--second query

select * 
from banking.customers
where city not in ('Kathmandu','Lalitpur');

--output
-- C104	Gita Rai	gita@mail.com	9801000004	Pokhara	1995-07-08	true	3
-- C106	Anita Gurung	anita@mail.com	9801000006	Pokhara	1999-12-25	true	3
-- C107	Suman Adhikari	suman@mail.com		Butwal	1987-03-14	true	4
-- C109	Ramesh Thapa	ram@mail.com	9801000009	Biratnagar	1983-01-19	true	5
-- C110	Sunita KC	sunita@mail.com	9801000010	Biratnagar	1996-04-22	true	5
-- C111	Kiran Joshi			Butwal	2000-08-30	true	


--third query

select * 
from banking.accounts 
where status <> 'active';

--output
-- A1006	C105	saving	0.00	dormant	2021-05-05
-- A1013	C110	saving	12000.00	dormant	2020-12-15
-- A1016	C104	fixed		closed	2018-06-01

--Task 4

--query1
select * 
from banking.customers 
where email is null
or phone is null;
--output
-- C103	Hari Karki	hari@mail.com		Kathmandu	1985-02-20	true	1
-- C105	Bikash Shrestha		9801000005	Kathmandu	1990-09-30	false	1
-- C107	Suman Adhikari	suman@mail.com		Butwal	1987-03-14	true	4
-- C111	Kiran Joshi			Butwal	2000-08-30	true	

--query 2
select *
from banking.accounts 
where balance is null;
--output 
-- A1016	C104	fixed		closed	2018-06-01

--query 3
select * 
from banking.customers 
where email is not null
or phone is not null;

--output

-- C101	Ram Thapa	ram@mail.com	9801000001	Kathmandu	1988-05-12	true	1
-- C102	Sita Sharma	sita@mail.com	9801000002	Lalitpur	1992-11-03	true	2
-- C103	Hari Karki	hari@mail.com		Kathmandu	1985-02-20	true	1
-- C104	Gita Rai	gita@mail.com	9801000004	Pokhara	1995-07-08	true	3
-- C105	Bikash Shrestha		9801000005	Kathmandu	1990-09-30	false	1
-- C106	Anita Gurung	anita@mail.com	9801000006	Pokhara	1999-12-25	true	3
-- C107	Suman Adhikari	suman@mail.com		Butwal	1987-03-14	true	4
-- C108	Puja Magar	puja@mail.com	9801000008	Lalitpur	2001-06-01	true	2
-- C109	Ramesh Thapa	ram@mail.com	9801000009	Biratnagar	1983-01-19	true	5
-- C110	Sunita KC	sunita@mail.com	9801000010	Biratnagar	1996-04-22	true	5
-- C112	Manish Lama	manish@mail.com	9801000012	Kathmandu	1979-10-10	true	1



--Task 5

select
	account_no,
	account_type,
	case 
		when balance >= 100000 then 'High'
		when balance >=20000 then 'Medium'
		when balance > 0 then 'Low'
	else
		'Zero or Unknown'
end as balance_band,
	case 
		when status = 'active' then 'Open'
		when status = 'dormant' then 'Needs follow-up'
	else
		'Closed'
	end as status_label
from banking.accounts;

--output

-- A1001	saving	Medium	Open
-- A1002	fixed	High	Open
-- A1003	current	High	Open
-- A1004	saving	Low	Open
-- A1005	saving	Medium	Open
-- A1006	saving	Zero or Unknown	Needs follow-up
-- A1007	current	Low	Open
-- A1008	saving	High	Open
-- A1009	saving	Low	Open
-- A1010	fixed	High	Open
-- A1011	saving	Medium	Open
-- A1012	current	Medium	Open
-- A1013	saving	Low	Needs follow-up
-- A1014	saving	Low	Open
-- A1015	saving	Medium	Open
-- A1016	fixed	Zero or Unknown	Closed


--Task 6

SELECT 
	account_no, balance * 0.05 AS interest 
	FROM banking.accounts
	WHERE interest > 3000;

--error

--SQL Error [42703]: ERROR: column "interest" does not exist
  --Position: 80


SELECT account_no, balance * 0.05 AS interest
FROM banking.accounts
WHERE balance * 0.05 > 3000
ORDER BY interest DESC;

--ouput

-- A1002	15000.0000
-- A1010	7500.0000
-- A1003	6000.0000
-- A1008	5145.0000
-- A1012	4450.0000
-- A1005	3517.5000


--Task 7 

SELECT city, COUNT(*) AS active_customers   -- 5
FROM banking.customers                      -- 1
WHERE is_active = TRUE                      -- 2
GROUP BY city                               -- 3
HAVING COUNT(*) >= 2                        -- 4
ORDER BY active_customers DESC, city        -- 6
LIMIT 3;                                    -- 7


--output
--Kathmandu	3
--Biratnagar	2
--Butwal	2

--Task 8

SELECT
  (SELECT COUNT(*) FROM banking.branches)     AS branches,
  (SELECT COUNT(*) FROM banking.customers)    AS customers,
  (SELECT COUNT(*) FROM banking.accounts)     AS accounts,
  (SELECT COUNT(*) FROM banking.transactions) AS transactions;

SELECT
  (SELECT COUNT(*) FROM banking.transactions
    WHERE amount <= 0 OR amount IS NULL)      AS bad_amounts,
  (SELECT COUNT(*) FROM banking.accounts
    WHERE balance < 0 OR balance IS NULL)     AS bad_balances,
  (SELECT COUNT(*) FROM banking.transactions
    WHERE txn_date > CURRENT_TIMESTAMP)       AS future_txns;

--output 

--1	1	0


--Task 9


SELECT customer_id, full_name
FROM banking.customers
WHERE branch_id IS NULL;
--output

--C111	Kiran Joshi


SELECT account_no, customer_id
FROM banking.accounts
WHERE customer_id NOT IN (
  SELECT customer_id FROM banking.customers
);

--ouput


--A1015	C999

SELECT txn_id, account_no, amount
FROM banking.transactions
WHERE account_no NOT IN (
  SELECT account_no FROM banking.accounts
);


--output

--25	A1099	25000.00


--Task 10

select  account_no, txn_date, txn_type, amount ,count(*) as copies
from banking.transactions
group by account_no, txn_date, txn_type, amount
having count(*) > 1;

--output 

--A1003	2026-11-25	debit	40000.00	2



select * from banking.customers  ;

select email , count(*) as copies
from banking.customers
where email is not null
group by banking.customers.email 
having count(*) > 1;

--ouput

--ram@mail.com	2


select 
	count(*) as total_customers,
	sum(case when email is null then 1 else 0 end) as missing_email,
	sum(case when phone is null then 1 else 0 end) as missing_phone,
	sum(case when branch_id is null then 1 else 0 end) as missing_branch,
	sum(case when is_active is false then 1 else 0 end) as inactive
from banking.customers ;

--output 

--12	2	3	1	1

