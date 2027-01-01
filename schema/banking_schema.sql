DROP SCHEMA IF EXISTS banking CASCADE;
CREATE SCHEMA banking;

CREATE TABLE banking.branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    opened_on DATE
);
CREATE TABLE banking.customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    branch_id INT REFERENCES banking.branches(branch_id)
);
-- No foreign keys below: the data has quality problems on purpose
CREATE TABLE banking.accounts (
    account_no VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    account_type VARCHAR(10),
    balance NUMERIC(12,2),
    status VARCHAR(10),
    opened_on DATE
);
CREATE TABLE banking.transactions (
    txn_id INT PRIMARY KEY,
    account_no VARCHAR(10),
    txn_date DATE,
    txn_type VARCHAR(10),
    amount NUMERIC(12,2)
);
CREATE TABLE banking.branch_a_customers (customer_id VARCHAR(10), full_name VARCHAR(100), city VARCHAR(50));
CREATE TABLE banking.branch_b_customers (customer_id VARCHAR(10), full_name VARCHAR(100), city VARCHAR(50));

INSERT INTO banking.branches VALUES
(1,'Kathmandu Main','Kathmandu','2015-04-01'),
(2,'Lalitpur Branch','Lalitpur','2017-08-15'),
(3,'Pokhara Branch','Pokhara','2018-01-10'),
(4,'Butwal Branch','Butwal','2020-06-20'),
(5,'Biratnagar Branch','Biratnagar','2021-03-05'),
(6,'Dharan Branch','Dharan','2024-11-01');

INSERT INTO banking.customers VALUES
('C101','Ram Thapa','ram@mail.com','9801000001','Kathmandu','1988-05-12',TRUE,1),
('C102','Sita Sharma','sita@mail.com','9801000002','Lalitpur','1992-11-03',TRUE,2),
('C103','Hari Karki','hari@mail.com',NULL,'Kathmandu','1985-02-20',TRUE,1),
('C104','Gita Rai','gita@mail.com','9801000004','Pokhara','1995-07-08',TRUE,3),
('C105','Bikash Shrestha',NULL,'9801000005','Kathmandu','1990-09-30',FALSE,1),
('C106','Anita Gurung','anita@mail.com','9801000006','Pokhara','1999-12-25',TRUE,3),
('C107','Suman Adhikari','suman@mail.com',NULL,'Butwal','1987-03-14',TRUE,4),
('C108','Puja Magar','puja@mail.com','9801000008','Lalitpur','2001-06-01',TRUE,2),
('C109','Ramesh Thapa','ram@mail.com','9801000009','Biratnagar','1983-01-19',TRUE,5),
('C110','Sunita KC','sunita@mail.com','9801000010','Biratnagar','1996-04-22',TRUE,5),
('C111','Kiran Joshi',NULL,NULL,'Butwal','2000-08-30',TRUE,NULL),
('C112','Manish Lama','manish@mail.com','9801000012','Kathmandu','1979-10-10',TRUE,1);

INSERT INTO banking.accounts VALUES
('A1001','C101','saving',47250,'active','2016-03-10'),
('A1002','C101','fixed',300000,'active','2019-07-01'),
('A1003','C102','current',120000,'active','2018-02-14'),
('A1004','C103','saving',8400,'active','2020-09-09'),
('A1005','C104','saving',70350,'active','2019-01-20'),
('A1006','C105','saving',0,'dormant','2021-05-05'),
('A1007','C106','current',15500.50,'active','2022-11-11'),
('A1008','C107','saving',102900,'active','2017-06-30'),
('A1009','C108','saving',12000,'active','2024-02-29'),
('A1010','C103','fixed',150000,'active','2023-08-18'),
('A1011','C109','saving',56000,'active','2021-09-12'),
('A1012','C110','current',89000,'active','2022-04-01'),
('A1013','C110','saving',12000,'dormant','2020-12-15'),
('A1014','C111','saving',5000,'active','2025-01-10'),
('A1015','C999','saving',25000,'active','2023-05-05'),
('A1016','C104','fixed',NULL,'closed','2018-06-01');

INSERT INTO banking.transactions VALUES
(1,'A1001','2026-07-05','credit',20000),
(2,'A1001','2026-08-05','credit',20000),
(3,'A1001','2026-08-20','debit',15000),
(4,'A1001','2026-09-05','credit',20000),
(5,'A1001','2026-10-05','credit',22000),
(6,'A1001','2026-11-12','debit',30000),
(7,'A1003','2026-07-10','credit',50000),
(8,'A1003','2026-08-14','debit',12000),
(9,'A1003','2026-09-18','debit',8000),
(10,'A1003','2026-10-22','credit',65000),
(11,'A1003','2026-11-25','debit',40000),
(12,'A1008','2026-07-03','credit',15000),
(13,'A1008','2026-08-03','credit',15000),
(14,'A1008','2026-09-03','credit',18000),
(15,'A1008','2026-10-03','debit',5000),
(16,'A1012','2026-08-08','credit',30000),
(17,'A1012','2026-09-09','debit',9000),
(18,'A1012','2026-10-10','credit',30000),
(19,'A1012','2026-11-11','debit',21000),
(20,'A1012','2026-12-01','credit',35000),
(21,'A1005','2026-09-15','credit',10000),
(22,'A1005','2026-11-15','debit',2500),
(23,'A1011','2026-10-01','credit',56000),
(24,'A1003','2026-11-25','debit',40000),
(25,'A1099','2026-10-30','credit',25000),
(26,'A1009','2026-12-05','debit',-500);

INSERT INTO banking.branch_a_customers VALUES
('C101','Ram Thapa','Kathmandu'),('C103','Hari Karki','Kathmandu'),
('C105','Bikash Shrestha','Kathmandu'),('C112','Manish Lama','Kathmandu'),
('C109','Ramesh Thapa','Biratnagar');
INSERT INTO banking.branch_b_customers VALUES
('C102','Sita Sharma','Lalitpur'),('C108','Puja Magar','Lalitpur'),
('C109','Ramesh Thapa','Biratnagar'),('C110','Sunita KC','Biratnagar'),
('C101','Ram Thapa','Kathmandu');
