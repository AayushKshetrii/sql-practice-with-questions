--Task 1

select * from banking.accounts ;


select c.full_name , a.account_no , a.account_type , a.balance
from banking.customers as c 
inner join banking.accounts a 
	on a.customer_id = c.customer_id 
order by c.full_name;

--ouput 
--Anita Gurung	A1007	current	15500.50
--Bikash Shrestha	A1006	saving	0.00
--Gita Rai	A1005	saving	70350.00
--Gita Rai	A1016	fixed	
--Hari Karki	A1010	fixed	150000.00
--Hari Karki	A1004	saving	8400.00
--Kiran Joshi	A1014	saving	5000.00
--Puja Magar	A1009	saving	12000.00
--Ramesh Thapa	A1011	saving	56000.00
--Ram Thapa	A1001	saving	47250.00
--Ram Thapa	A1002	fixed	300000.00
--Sita Sharma	A1003	current	120000.00
--Suman Adhikari	A1008	saving	102900.00
--Sunita KC	A1012	current	89000.00
--Sunita KC	A1013	saving	12000.00


--Task 2

select c.full_name , a.account_no 
from banking.customers as c 
left join banking.accounts a 
	on a.customer_id = c.customer_id 
order by c.full_name;

--output 
--
--Anita Gurung	A1007
--Bikash Shrestha	A1006
--Gita Rai	A1005
--Gita Rai	A1016
--Hari Karki	A1010
--Hari Karki	A1004
--Kiran Joshi	A1014
--Manish Lama	
--Puja Magar	A1009
--Ramesh Thapa	A1011
--Ram Thapa	A1002
--Ram Thapa	A1001
--Sita Sharma	A1003
--Suman Adhikari	A1008
--Sunita KC	A1013
--Sunita KC	A1012



select c.customer_id,c.full_name , a.account_no 
from banking.customers as c 
left join banking.accounts a 
	on a.customer_id = c.customer_id 
	where a.account_no is null
order by c.full_name;


--output 

--C112	Manish Lama	

--Task 3


select c.full_name ,b.branch_name 
from banking.customers as c 
right join banking.branches b  
	on b.branch_id  = c.branch_id ;

--output 

--Manish Lama	Kathmandu Main
--Bikash Shrestha	Kathmandu Main
--Hari Karki	Kathmandu Main
--Ram Thapa	Kathmandu Main
--Puja Magar	Lalitpur Branch
--Sita Sharma	Lalitpur Branch
--Anita Gurung	Pokhara Branch
--Gita Rai	Pokhara Branch
--Suman Adhikari	Butwal Branch
--Sunita KC	Biratnagar Branch
--Ramesh Thapa	Biratnagar Branch
--	Dharan Branch



select c.full_name ,b.branch_name 
from banking.customers as c 
right join banking.branches b  
	on b.branch_id  = c.branch_id 
	where c.full_name is null;

--output

--	Dharan Branch

--Task 4


SELECT c.customer_id, c.full_name,
       a.account_no, a.customer_id AS account_customer_id
FROM banking.customers AS c
FULL OUTER JOIN banking.accounts AS a
  ON a.customer_id = c.customer_id
WHERE c.customer_id IS NULL      -- account with no valid customer
   OR a.account_no IS NULL;      -- customer with no account
   
   --output
   
--   		A1015	C999
--C112	Manish Lama		
   
   
  --Task 5
   
 
 -- Kiran Joshi  account is missed because his branch_id is NULL.
select b.branch_name, c.full_name, a.account_no, a.balance
from  banking.branches as b
inner join banking.customers as c
  on c.branch_id = b.branch_id
inner join banking.accounts as a
  on a.customer_id = c.customer_id
where a.status = 'active'
order by b.branch_name, a.balance desc;


--output

--Biratnagar Branch	Sunita KC	A1012	89000.00
--Biratnagar Branch	Ramesh Thapa	A1011	56000.00
--Butwal Branch	Suman Adhikari	A1008	102900.00
--Kathmandu Main	Ram Thapa	A1002	300000.00
--Kathmandu Main	Hari Karki	A1010	150000.00
--Kathmandu Main	Ram Thapa	A1001	47250.00
--Kathmandu Main	Hari Karki	A1004	8400.00
--Lalitpur Branch	Sita Sharma	A1003	120000.00
--Lalitpur Branch	Puja Magar	A1009	12000.00
--Pokhara Branch	Gita Rai	A1005	70350.00
--Pokhara Branch	Anita Gurung	A1007	15500.50

--Task 6
select 
 	count(*) as accounts,
 	sum(balance) as total_balance,
 	round(avg(balance),2)  as avg_balance,
 	min(balance) as min,
 	max(balance) as max
 	from banking.accounts 
 where status = 'active';

--output 

--13	1001400.50	77030.81	5000.00	300000.00

--Task 7

select 
	count(*) as all_customers,
	count(email) as with_email,
	count(distinct email) as unique_emails,
	count(distinct city) as cities
	from banking.customers ;

--output

--12	10	9	5

select 
	min(opened_on) as oldest_account,
	max(opened_on) as newest_account
	from banking.accounts ;

--output

--2016-03-10	2025-01-10


--Task 8 

select 
	account_type , count(*) as number_of_accounts , 
	sum(balance) as total_balance,
	round(avg(balance),2)  as avg_balance
	from banking.accounts
	group by account_type 
	order by total_balance desc;

--output

--fixed	3	450000.00	225000.00
--saving	10	338900.00	33890.00
--current	3	224500.50	74833.50


--Task 9 

select b.branch_name , 
		a.account_type,
		count(*) as accounts,
		sum(a.balance) as total_balance
from banking.branches as b
inner join banking.customers c 
	 on c.branch_id = b.branch_id
inner join banking.accounts a 
	on a.customer_id = c.customer_id
where a.status = 'active'
group by b.branch_name , a.account_type
having sum(a.balance)> 50000
ORDER BY b.branch_name, total_balance DESC;

--output
--Biratnagar Branch	current	1	89000.00
--Biratnagar Branch	saving	1	56000.00
--Butwal Branch	saving	1	102900.00
--Kathmandu Main	fixed	2	450000.00
--Kathmandu Main	saving	2	55650.00
--Lalitpur Branch	current	1	120000.00
--Pokhara Branch	saving	1	70350.00





--Task 10



select b.branch_name,
	count(distinct(c.customer_id)) as customers,
	count(a.account_no) as active_accounts,
	sum(a.balance) as total_active_balance, 
	round(avg(a.balance),2) as avg_balance
from banking.branches b
inner join banking.customers c 
 on c.branch_id  = b.branch_id
inner join banking.accounts a 
 on a.customer_id = c.customer_id
where a.status = 'active'
 group by b.branch_name 
 order by total_active_balance desc
 limit 5;

--output 
--
--Kathmandu Main	2	4	505650.00	126412.50
--Biratnagar Branch	2	2	145000.00	72500.00
--Lalitpur Branch	2	2	132000.00	66000.00
--Butwal Branch	1	1	102900.00	102900.00
--Pokhara Branch	2	2	85850.50	42925.25
