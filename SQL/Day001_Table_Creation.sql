-- creating the database
create database 75_challenge ;
use 75_challenge;
show tables;
-- creating the customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    date_of_birth DATE,
    gender VARCHAR(10),
    city VARCHAR(50),
    state VARCHAR(50),
    registration_date DATE,
    customer_status VARCHAR(20)
);

-- inserting the data
INSERT INTO customers
(customer_id, first_name, last_name, email, phone,
 date_of_birth, gender, city, state,
 registration_date, customer_status)
VALUES
(1001, 'Aarav', 'Sharma', 'aarav@gmail.com', '9876543210',
 '1995-04-12', 'Male', 'Pune', 'Maharashtra', '2020-01-15', 'Active'),

(1002, 'Ananya', 'Patel', 'ananya@gmail.com', '9876543211',
 '1998-08-25', 'Female', 'Mumbai', 'Maharashtra', '2020-03-20', 'Active'),

(1003, 'Rohan', 'Verma', 'rohan@gmail.com', '9876543212',
 '1992-11-10', 'Male', 'Delhi', 'Delhi', '2021-05-10', 'Active'),

(1004, 'Sneha', 'Reddy', 'sneha@gmail.com', '9876543213',
 '1996-02-18', 'Female', 'Hyderabad', 'Telangana', '2021-07-12', 'Active'),

(1005, 'Kunal', 'Mehta', NULL, '9876543214',
 '1989-06-30', 'Male', 'Ahmedabad', 'Gujarat', '2021-09-05', 'Active'),

(1006, 'Priya', 'Nair', 'priya@gmail.com', '9876543215',
 '1997-12-05', 'Female', 'Kochi', 'Kerala', '2022-01-18', 'Active'),

(1007, 'Aditya', 'Singh', 'aditya@gmail.com', '9876543216',
 '1990-03-22', 'Male', 'Jaipur', 'Rajasthan', '2022-04-25', 'Inactive'),

(1008, 'Meera', 'Iyer', 'meera@gmail.com', '9876543217',
 '1994-09-14', 'Female', 'Chennai', 'Tamil Nadu', '2022-06-15', 'Active'),

(1009, 'Vikram', 'Joshi', 'vikram@gmail.com', '9876543218',
 '1987-01-08', 'Male', 'Pune', 'Maharashtra', '2022-08-20', 'Active'),

(1010, 'Kavya', 'Rao', 'kavya@gmail.com', '9876543219',
 '2000-07-19', 'Female', 'Bangalore', 'Karnataka', '2023-02-11', 'Active'),

(1011, 'Arjun', 'Desai', 'arjun@gmail.com', '9876543220',
 '1993-05-27', 'Male', 'Surat', 'Gujarat', '2023-04-09', 'Active'),

(1012, 'Pooja', 'Kulkarni', NULL, '9876543221',
 '1999-10-03', 'Female', 'Pune', 'Maharashtra', '2023-07-14', 'Active'),

(1013, 'Rahul', 'Malhotra', 'rahul@gmail.com', '9876543222',
 '1985-12-16', 'Male', 'Chandigarh', 'Punjab', '2023-09-21', 'Inactive'),

(1014, 'Diya', 'Shah', 'diya@gmail.com', '9876543223',
 '2001-02-09', 'Female', 'Mumbai', 'Maharashtra', '2024-01-08', 'Active'),

(1015, 'Nikhil', 'Rao', 'nikhil@gmail.com', '9876543224',
 '1991-08-31', 'Male', 'Hyderabad', 'Telangana', '2024-03-17', 'Active');

-- creating the 2nd table = branches
CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    ifsc_code VARCHAR(15) UNIQUE,
    city VARCHAR(50),
    state VARCHAR(50),
    branch_address VARCHAR(200),
    contact_number VARCHAR(15),
    opening_date DATE,
    branch_status VARCHAR(20)
);
-- inserting the data
INSERT INTO branches
(branch_id, branch_name, ifsc_code, city, state,
 branch_address, contact_number, opening_date, branch_status)
VALUES
(201, 'Pune Main Branch', 'BANK000201', 'Pune', 'Maharashtra',
 'FC Road, Shivajinagar, Pune', '02040002001', '2005-04-15', 'Active'),

(202, 'Mumbai Central Branch', 'BANK000202', 'Mumbai', 'Maharashtra',
 'Dadar West, Mumbai', '02240002002', '2008-06-20', 'Active'),

(203, 'Delhi Main Branch', 'BANK000203', 'Delhi', 'Delhi',
 'Connaught Place, New Delhi', '01140002003', '2003-02-10', 'Active'),

(204, 'Hyderabad Branch', 'BANK000204', 'Hyderabad', 'Telangana',
 'Banjara Hills, Hyderabad', '04040002004', '2010-09-12', 'Active'),

(205, 'Bangalore Branch', 'BANK000205', 'Bangalore', 'Karnataka',
 'MG Road, Bangalore', '08040002005', '2012-03-25', 'Active'),

(206, 'Chennai Branch', 'BANK000206', 'Chennai', 'Tamil Nadu',
 'Anna Salai, Chennai', '04440002006', '2011-07-18', 'Active'),

(207, 'Ahmedabad Branch', 'BANK000207', 'Ahmedabad', 'Gujarat',
 'CG Road, Ahmedabad', '07940002007', '2014-11-05', 'Active'),

(208, 'Jaipur Branch', 'BANK000208', 'Jaipur', 'Rajasthan',
 'MI Road, Jaipur', '01414000208', '2016-01-15', 'Inactive'),

(209, 'Kochi Branch', 'BANK000209', 'Kochi', 'Kerala',
 'MG Road, Kochi', '04844000209', '2018-05-20', 'Active'),

(210, 'Surat Branch', 'BANK000210', 'Surat', 'Gujarat',
 'Ring Road, Surat', '02614000210', '2019-08-10', 'Active');

-- creating the table 3 = accounts
CREATE TABLE accounts (
    account_id BIGINT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    account_number VARCHAR(20) UNIQUE,
    account_type VARCHAR(30),
    opening_date DATE,
    balance DECIMAL(15,2),
    currency VARCHAR(10),
    account_status VARCHAR(20),
    interest_rate DECIMAL(5,2),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);
-- inserting the data
INSERT INTO accounts
(account_id, customer_id, branch_id, account_number,
 account_type, opening_date, balance, currency,
 account_status, interest_rate)
VALUES

(3001, 1001, 201, 'ACC1000001', 'Savings',
 '2020-02-01', 85000.00, 'INR', 'Active', 3.50),

(3002, 1002, 202, 'ACC1000002', 'Current',
 '2020-04-15', 250000.00, 'INR', 'Active', 0.00),

(3003, 1003, 203, 'ACC1000003', 'Savings',
 '2021-06-01', 125000.00, 'INR', 'Active', 3.50),

(3004, 1004, 204, 'ACC1000004', 'Salary',
 '2021-08-01', 65000.00, 'INR', 'Active', 0.00),

(3005, 1005, 207, 'ACC1000005', 'Savings',
 '2021-10-10', 45000.00, 'INR', 'Active', 3.50),

(3006, 1001, 201, 'ACC1000006', 'Fixed Deposit',
 '2022-01-15', 200000.00, 'INR', 'Active', 6.50),

(3007, 1006, 209, 'ACC1000007', 'Savings',
 '2022-02-10', 95000.00, 'INR', 'Active', 3.50),

(3008, 1007, 208, 'ACC1000008', 'Current',
 '2022-05-01', 180000.00, 'INR', 'Inactive', 0.00),

(3009, 1008, 206, 'ACC1000009', 'Savings',
 '2022-07-20', 75000.00, 'INR', 'Active', 3.50),

(3010, 1009, 201, 'ACC1000010', 'Salary',
 '2022-09-01', 55000.00, 'INR', 'Active', 0.00),

(3011, 1010, 205, 'ACC1000011', 'Savings',
 '2023-03-01', 145000.00, 'INR', 'Active', 3.50),

(3012, 1011, 210, 'ACC1000012', 'Current',
 '2023-05-15', 320000.00, 'INR', 'Active', 0.00),

(3013, 1012, 201, 'ACC1000013', 'Savings',
 '2023-08-01', 38000.00, 'INR', 'Active', 3.50),

(3014, 1013, 203, 'ACC1000014', 'Savings',
 '2023-10-01', 0.00, 'INR', 'Frozen', 3.50),

(3015, 1014, 202, 'ACC1000015', 'Salary',
 '2024-02-01', 89000.00, 'INR', 'Active', 0.00),

(3016, 1015, 204, 'ACC1000016', 'Savings',
 '2024-04-01', 110000.00, 'INR', 'Active', 3.50),

(3017, 1002, 202, 'ACC1000017', 'Savings',
 '2024-05-10', 65000.00, 'INR', 'Active', 3.50),

(3018, 1003, 203, 'ACC1000018', 'Salary',
 '2024-06-01', 42000.00, 'INR', 'Active', 0.00),

(3019, 1006, 209, 'ACC1000019', 'Current',
 '2024-07-15', 275000.00, 'INR', 'Active', 0.00),

(3020, 1010, 205, 'ACC1000020', 'Savings',
 '2024-09-01', 500.00, 'INR', 'Active', 3.50);

-- 4th table = account_types
CREATE TABLE account_types (
    account_type_id INT PRIMARY KEY,
    account_type_name VARCHAR(50) NOT NULL UNIQUE,
    minimum_balance DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    account_description VARCHAR(200)
);
-- adding the data
INSERT INTO account_types
(account_type_id, account_type_name, minimum_balance,
 interest_rate, account_description)
VALUES
(1, 'Savings', 1000.00, 3.50, 'Regular savings account'),
(2, 'Current', 5000.00, 0.00, 'Business current account'),
(3, 'Salary', 0.00, 0.00, 'Salary linked bank account'),
(4, 'Fixed Deposit', 10000.00, 6.50, 'Fixed term deposit account'),
(5, 'Recurring Deposit', 500.00, 5.50, 'Monthly recurring deposit account'),
(6, 'Student', 0.00, 3.00, 'Student savings account');
-- altering the customer table with updated data
ALTER TABLE accounts
ADD COLUMN account_type_id INT;
UPDATE accounts
SET account_type_id =
    CASE account_type
        WHEN 'Savings' THEN 1
        WHEN 'Current' THEN 2
        WHEN 'Salary' THEN 3
        WHEN 'Fixed Deposit' THEN 4
    END;
-- adding the foreign key
ALTER TABLE accounts
ADD CONSTRAINT fk_accounts_type
FOREIGN KEY (account_type_id)
REFERENCES account_types(account_type_id);

-- creating 5th table
CREATE TABLE transactions (
    transaction_id BIGINT PRIMARY KEY,
    account_id BIGINT,
    transaction_date DATETIME,
    transaction_type VARCHAR(30),
    transaction_amount DECIMAL(15,2),
    transaction_mode VARCHAR(30),
    transaction_status VARCHAR(20),
    reference_number VARCHAR(50) UNIQUE,
    description VARCHAR(200),

    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
-- adding data
INSERT INTO transactions
(transaction_id, account_id, transaction_date,
 transaction_type, transaction_amount, transaction_mode,
 transaction_status, reference_number, description)
VALUES

(5001, 3001, '2024-01-05 09:15:00', 'Deposit', 25000, 'Cash', 'Success', 'TXN10001', 'Cash deposit'),
(5002, 3001, '2024-01-08 11:30:00', 'Withdrawal', 5000, 'ATM', 'Success', 'TXN10002', 'ATM withdrawal'),
(5003, 3002, '2024-01-10 14:20:00', 'Deposit', 50000, 'NEFT', 'Success', 'TXN10003', 'NEFT deposit'),
(5004, 3003, '2024-01-12 10:45:00', 'Transfer', 12000, 'UPI', 'Success', 'TXN10004', 'Online transfer'),
(5005, 3004, '2024-01-15 16:00:00', 'Deposit', 30000, 'IMPS', 'Success', 'TXN10005', 'IMPS deposit'),

(5006, 3005, '2024-01-20 12:10:00', 'Withdrawal', 8000, 'ATM', 'Success', 'TXN10006', 'ATM withdrawal'),
(5007, 3006, '2024-02-01 09:00:00', 'Deposit', 100000, 'NEFT', 'Success', 'TXN10007', 'FD funding deposit'),
(5008, 3007, '2024-02-05 13:25:00', 'Transfer', 15000, 'UPI', 'Success', 'TXN10008', 'UPI transfer'),
(5009, 3008, '2024-02-10 15:40:00', 'Withdrawal', 20000, 'ATM', 'Failed', 'TXN10009', 'Insufficient balance'),
(5010, 3009, '2024-02-15 10:30:00', 'Deposit', 40000, 'Cash', 'Success', 'TXN10010', 'Cash deposit'),

(5011, 3010, '2024-03-01 11:15:00', 'Transfer', 10000, 'IMPS', 'Success', 'TXN10011', 'Fund transfer'),
(5012, 3011, '2024-03-05 12:00:00', 'Deposit', 60000, 'NEFT', 'Success', 'TXN10012', 'Salary deposit'),
(5013, 3012, '2024-03-10 09:45:00', 'Withdrawal', 25000, 'ATM', 'Success', 'TXN10013', 'ATM withdrawal'),
(5014, 3013, '2024-03-15 14:30:00', 'Transfer', 5000, 'UPI', 'Pending', 'TXN10014', 'Pending UPI transfer'),
(5015, 3014, '2024-03-20 16:20:00', 'Deposit', 35000, 'Cash', 'Success', 'TXN10015', 'Cash deposit'),

(5016, 3015, '2024-04-01 10:00:00', 'Deposit', 45000, 'NEFT', 'Success', 'TXN10016', 'Salary credit'),
(5017, 3016, '2024-04-05 11:20:00', 'Withdrawal', 12000, 'ATM', 'Success', 'TXN10017', 'ATM withdrawal'),
(5018, 3017, '2024-04-10 13:15:00', 'Transfer', 18000, 'UPI', 'Success', 'TXN10018', 'Online transfer'),
(5019, 3018, '2024-04-15 15:30:00', 'Deposit', 22000, 'Cash', 'Success', 'TXN10019', 'Cash deposit'),
(5020, 3019, '2024-04-20 09:40:00', 'Withdrawal', 100000, 'NEFT', 'Failed', 'TXN10020', 'Transaction declined'),

(5021, 3020, '2024-05-01 10:15:00', 'Deposit', 50000, 'IMPS', 'Success', 'TXN10021', 'IMPS deposit'),
(5022, 3001, '2024-05-05 12:30:00', 'Transfer', 7500, 'UPI', 'Success', 'TXN10022', 'UPI payment'),
(5023, 3002, '2024-05-10 14:00:00', 'Withdrawal', 15000, 'ATM', 'Success', 'TXN10023', 'ATM withdrawal'),
(5024, 3003, '2024-05-15 16:45:00', 'Deposit', 28000, 'Cash', 'Success', 'TXN10024', 'Cash deposit'),
(5025, 3004, '2024-05-20 11:10:00', 'Transfer', 9000, 'NEFT', 'Pending', 'TXN10025', 'Pending NEFT transfer'),

(5026, 3005, '2024-06-01 09:30:00', 'Deposit', 15000, 'UPI', 'Success', 'TXN10026', 'UPI deposit'),
(5027, 3006, '2024-06-05 13:20:00', 'Withdrawal', 20000, 'NEFT', 'Success', 'TXN10027', 'Fund withdrawal'),
(5028, 3007, '2024-06-10 15:50:00', 'Transfer', 12000, 'IMPS', 'Failed', 'TXN10028', 'Transfer declined'),
(5029, 3009, '2024-06-15 10:25:00', 'Deposit', 32000, 'Cash', 'Success', 'TXN10029', 'Cash deposit'),
(5030, 3011, '2024-06-20 12:40:00', 'Withdrawal', 7000, 'ATM', 'Success', 'TXN10030', 'ATM withdrawal');

-- 6th table : cards
CREATE TABLE cards (
    card_id INT PRIMARY KEY,
    account_id BIGINT,
    card_number VARCHAR(20) UNIQUE,
    card_type VARCHAR(20),
    card_network VARCHAR(20),
    issue_date DATE,
    expiry_date DATE,
    credit_limit DECIMAL(15,2),
    card_status VARCHAR(20),
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
INSERT INTO cards
(card_id, account_id, card_number, card_type, card_network, issue_date, expiry_date, credit_limit, card_status)
VALUES
(7001, 3001, 'CARD10000001', 'Debit', 'Visa', '2020-03-01', '2025-03-01', 0.00, 'Expired'),
(7002, 3002, 'CARD10000002', 'Credit', 'Mastercard', '2020-05-01', '2028-05-01', 150000.00, 'Active'),
(7003, 3003, 'CARD10000003', 'Debit', 'RuPay', '2021-07-01', '2026-07-01', 0.00, 'Active'),
(7004, 3004, 'CARD10000004', 'Debit', 'Visa', '2021-09-01', '2026-09-01', 0.00, 'Active'),
(7005, 3005, 'CARD10000005', 'Credit', 'Visa', '2021-11-01', '2027-11-01', 100000.00, 'Active'),
(7006, 3007, 'CARD10000006', 'Debit', 'Mastercard', '2022-03-01', '2027-03-01', 0.00, 'Blocked'),
(7007, 3008, 'CARD10000007', 'Debit', 'RuPay', '2022-06-01', '2027-06-01', 0.00, 'Inactive'),
(7008, 3009, 'CARD10000008', 'Credit', 'Visa', '2022-08-01', '2027-08-01', 75000.00, 'Active'),
(7009, 3010, 'CARD10000009', 'Debit', 'Mastercard', '2022-10-01', '2027-10-01', 0.00, 'Active'),
(7010, 3011, 'CARD10000010', 'Credit', 'Visa', '2023-04-01', '2028-04-01', 200000.00, 'Active'),
(7011, 3012, 'CARD10000011', 'Debit', 'RuPay', '2023-06-01', '2028-06-01', 0.00, 'Active'),
(7012, 3013, 'CARD10000012', 'Debit', 'Visa', '2023-09-01', '2028-09-01', 0.00, 'Active'),
(7013, 3015, 'CARD10000013', 'Credit', 'Mastercard', '2024-03-01', '2029-03-01', 125000.00, 'Active'),
(7014, 3016, 'CARD10000014', 'Debit', 'RuPay', '2024-05-01', '2029-05-01', 0.00, 'Active'),
(7015, 3017, 'CARD10000015', 'Credit', 'Visa', '2024-06-01', '2029-06-01', 90000.00, 'Pending');

-- 7th table : loans
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    account_id BIGINT,
    loan_type VARCHAR(30),
    loan_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    loan_start_date DATE,
    loan_end_date DATE,
    loan_status VARCHAR(20),
    outstanding_amount DECIMAL(15,2),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
INSERT INTO loans
(loan_id, customer_id, account_id, loan_type, loan_amount, interest_rate, loan_start_date, loan_end_date, loan_status, outstanding_amount)
VALUES
(8001, 1001, 3001, 'Home Loan', 5000000.00, 8.50, '2021-01-15', '2041-01-15', 'Active', 4200000.00),
(8002, 1002, 3002, 'Personal Loan', 500000.00, 11.50, '2021-05-10', '2026-05-10', 'Active', 250000.00),
(8003, 1003, 3003, 'Car Loan', 1200000.00, 9.00, '2022-02-01', '2027-02-01', 'Active', 750000.00),
(8004, 1004, 3004, 'Education Loan', 800000.00, 7.50, '2022-06-15', '2030-06-15', 'Active', 650000.00),
(8005, 1005, 3005, 'Personal Loan', 300000.00, 12.00, '2022-09-01', '2025-09-01', 'Closed', 0.00),
(8006, 1006, 3007, 'Home Loan', 3500000.00, 8.25, '2023-01-10', '2043-01-10', 'Active', 3200000.00),
(8007, 1007, 3008, 'Car Loan', 900000.00, 9.50, '2023-03-15', '2028-03-15', 'Active', 700000.00),
(8008, 1008, 3009, 'Personal Loan', 400000.00, 11.00, '2023-05-20', '2027-05-20', 'Active', 300000.00),
(8009, 1009, 3010, 'Business Loan', 2500000.00, 10.00, '2023-07-01', '2030-07-01', 'Active', 2200000.00),
(8010, 1010, 3011, 'Education Loan', 600000.00, 7.25, '2023-09-10', '2030-09-10', 'Active', 500000.00),
(8011, 1011, 3012, 'Home Loan', 4500000.00, 8.75, '2024-01-15', '2044-01-15', 'Active', 4300000.00),
(8012, 1012, 3013, 'Personal Loan', 250000.00, 12.50, '2024-03-01', '2027-03-01', 'Pending', 250000.00),
(8013, 1013, 3014, 'Car Loan', 1000000.00, 9.25, '2024-05-10', '2029-05-10', 'Defaulted', 850000.00),
(8014, 1014, 3015, 'Business Loan', 1800000.00, 10.50, '2024-07-01', '2031-07-01', 'Active', 1600000.00),
(8015, 1015, 3016, 'Education Loan', 700000.00, 7.75, '2024-09-15', '2032-09-15', 'Active', 650000.00);

-- 8th table : loan_payments
CREATE TABLE loan_payments (
    payment_id INT PRIMARY KEY,
    loan_id INT,
    payment_date DATE,
    payment_amount DECIMAL(12,2),
    payment_mode VARCHAR(30),
    payment_status VARCHAR(20),
    reference_number VARCHAR(50) UNIQUE,
    FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id)
);
INSERT INTO loan_payments
(payment_id, loan_id, payment_date, payment_amount, payment_mode, payment_status, reference_number)
VALUES
(9001, 8001, '2024-01-05', 45000.00, 'NEFT', 'Completed', 'LP10001'),
(9002, 8001, '2024-02-05', 45000.00, 'UPI', 'Completed', 'LP10002'),
(9003, 8002, '2024-01-10', 12000.00, 'Auto Debit', 'Completed', 'LP10003'),
(9004, 8002, '2024-02-10', 12000.00, 'Auto Debit', 'Completed', 'LP10004'),
(9005, 8003, '2024-01-15', 22000.00, 'NEFT', 'Completed', 'LP10005'),
(9006, 8003, '2024-02-15', 22000.00, 'NEFT', 'Completed', 'LP10006'),
(9007, 8004, '2024-01-20', 10000.00, 'UPI', 'Completed', 'LP10007'),
(9008, 8004, '2024-02-20', 10000.00, 'UPI', 'Failed', 'LP10008'),
(9009, 8006, '2024-03-05', 35000.00, 'Auto Debit', 'Completed', 'LP10009'),
(9010, 8006, '2024-04-05', 35000.00, 'Auto Debit', 'Completed', 'LP10010'),
(9011, 8007, '2024-03-10', 18000.00, 'NEFT', 'Completed', 'LP10011'),
(9012, 8007, '2024-04-10', 18000.00, 'NEFT', 'Pending', 'LP10012'),
(9013, 8008, '2024-03-15', 15000.00, 'UPI', 'Completed', 'LP10013'),
(9014, 8008, '2024-04-15', 15000.00, 'UPI', 'Completed', 'LP10014'),
(9015, 8009, '2024-05-01', 50000.00, 'NEFT', 'Completed', 'LP10015'),
(9016, 8009, '2024-06-01', 50000.00, 'NEFT', 'Completed', 'LP10016'),
(9017, 8010, '2024-05-10', 12000.00, 'Auto Debit', 'Failed', 'LP10017'),
(9018, 8011, '2024-06-15', 40000.00, 'NEFT', 'Completed', 'LP10018'),
(9019, 8014, '2024-08-01', 30000.00, 'UPI', 'Pending', 'LP10019'),
(9020, 8015, '2024-09-15', 14000.00, 'Auto Debit', 'Completed', 'LP10020');

-- 9th table : beneficiaries
CREATE TABLE beneficiaries (
    beneficiary_id INT PRIMARY KEY,
    customer_id INT,
    beneficiary_name VARCHAR(100) NOT NULL,
    beneficiary_account VARCHAR(20),
    beneficiary_bank VARCHAR(100),
    beneficiary_ifsc VARCHAR(15),
    relationship VARCHAR(30),
    added_date DATE,
    beneficiary_status VARCHAR(20),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
INSERT INTO beneficiaries
(beneficiary_id, customer_id, beneficiary_name, beneficiary_account, beneficiary_bank, beneficiary_ifsc, relationship, added_date, beneficiary_status)
VALUES
(10001, 1001, 'Amit Sharma', 'BEN100001', 'State Bank of India', 'SBIN0001001', 'Family', '2022-01-10', 'Active'),
(10002, 1001, 'Neha Verma', 'BEN100002', 'HDFC Bank', 'HDFC0001002', 'Friend', '2022-03-15', 'Active'),
(10003, 1002, 'Rahul Patel', 'BEN100003', 'ICICI Bank', 'ICIC0001003', 'Family', '2022-05-20', 'Active'),
(10004, 1003, 'Priya Singh', 'BEN100004', 'Axis Bank', 'UTIB0001004', 'Friend', '2022-07-12', 'Active'),
(10005, 1004, 'Karan Reddy', 'BEN100005', 'Kotak Bank', 'KKBK0001005', 'Business', '2022-09-01', 'Inactive'),
(10006, 1005, 'Sneha Mehta', 'BEN100006', 'SBI', 'SBIN0001006', 'Family', '2023-01-18', 'Active'),
(10007, 1006, 'Arjun Nair', 'BEN100007', 'HDFC Bank', 'HDFC0001007', 'Friend', '2023-03-25', 'Active'),
(10008, 1007, 'Pooja Singh', 'BEN100008', 'ICICI Bank', 'ICIC0001008', 'Family', '2023-05-10', 'Blocked'),
(10009, 1008, 'Vikram Iyer', 'BEN100009', 'Axis Bank', 'UTIB0001009', 'Business', '2023-07-15', 'Active'),
(10010, 1009, 'Meera Joshi', 'BEN100010', 'Kotak Bank', 'KKBK0001010', 'Family', '2023-09-20', 'Active'),
(10011, 1010, 'Rohan Rao', 'BEN100011', 'SBI', 'SBIN0001011', 'Friend', '2023-11-05', 'Active'),
(10012, 1011, 'Diya Desai', 'BEN100012', 'HDFC Bank', 'HDFC0001012', 'Family', '2024-01-12', 'Active'),
(10013, 1012, 'Nikhil Kulkarni', 'BEN100013', 'ICICI Bank', 'ICIC0001013', 'Business', '2024-03-18', 'Inactive'),
(10014, 1014, 'Ananya Shah', 'BEN100014', 'Axis Bank', 'UTIB0001014', 'Family', '2024-05-22', 'Active'),
(10015, 1015, 'Aarav Rao', 'BEN100015', 'Kotak Bank', 'KKBK0001015', 'Friend', '2024-07-30', 'Active');

-- 10th table : fund_transfers
CREATE TABLE fund_transfers (
    transfer_id INT PRIMARY KEY,
    sender_account_id BIGINT,
    receiver_account_id BIGINT,
    beneficiary_id INT,
    transfer_date DATETIME,
    transfer_amount DECIMAL(15,2),
    transfer_mode VARCHAR(30),
    transfer_status VARCHAR(20),
    reference_number VARCHAR(50) UNIQUE,
    remarks VARCHAR(200),
    FOREIGN KEY (sender_account_id)
        REFERENCES accounts(account_id),
    FOREIGN KEY (receiver_account_id)
        REFERENCES accounts(account_id),
    FOREIGN KEY (beneficiary_id)
        REFERENCES beneficiaries(beneficiary_id)
);
INSERT INTO fund_transfers
(transfer_id, sender_account_id, receiver_account_id, beneficiary_id, transfer_date, transfer_amount, transfer_mode, transfer_status, reference_number, remarks)
VALUES
(11001, 3001, 3002, 10001, '2024-01-05 10:15:00', 5000.00, 'UPI', 'Success', 'FT10001', 'Family transfer'),
(11002, 3001, 3003, 10002, '2024-01-10 11:30:00', 10000.00, 'NEFT', 'Success', 'FT10002', 'Personal transfer'),
(11003, 3002, 3004, 10003, '2024-01-15 12:45:00', 25000.00, 'IMPS', 'Success', 'FT10003', 'Business payment'),
(11004, 3003, 3005, 10004, '2024-02-01 09:20:00', 7500.00, 'UPI', 'Success', 'FT10004', 'Personal payment'),
(11005, 3004, 3006, 10005, '2024-02-05 14:10:00', 15000.00, 'NEFT', 'Pending', 'FT10005', 'Pending transfer'),
(11006, 3005, 3007, 10006, '2024-02-10 16:00:00', 8000.00, 'UPI', 'Success', 'FT10006', 'Family transfer'),
(11007, 3007, 3008, 10007, '2024-02-15 10:30:00', 12000.00, 'IMPS', 'Failed', 'FT10007', 'Transfer declined'),
(11008, 3008, 3009, 10008, '2024-03-01 11:45:00', 20000.00, 'NEFT', 'Success', 'FT10008', 'Business transfer'),
(11009, 3009, 3010, 10009, '2024-03-05 13:20:00', 6500.00, 'UPI', 'Success', 'FT10009', 'Personal transfer'),
(11010, 3010, 3011, 10010, '2024-03-10 15:15:00', 18000.00, 'IMPS', 'Success', 'FT10010', 'Family transfer'),
(11011, 3011, 3012, 10011, '2024-03-15 09:40:00', 30000.00, 'NEFT', 'Success', 'FT10011', 'Business payment'),
(11012, 3012, 3013, 10012, '2024-04-01 10:50:00', 9500.00, 'UPI', 'Pending', 'FT10012', 'Pending payment'),
(11013, 3013, 3014, 10013, '2024-04-05 12:25:00', 11000.00, 'IMPS', 'Success', 'FT10013', 'Personal transfer'),
(11014, 3014, 3015, 10014, '2024-04-10 14:35:00', 22000.00, 'NEFT', 'Success', 'FT10014', 'Family payment'),
(11015, 3015, 3016, 10015, '2024-04-15 16:45:00', 17500.00, 'UPI', 'Success', 'FT10015', 'Personal payment'),
(11016, 3016, 3001, 10001, '2024-05-01 09:15:00', 40000.00, 'NEFT', 'Success', 'FT10016', 'Repayment transfer'),
(11017, 3001, 3007, 10002, '2024-05-05 11:10:00', 6000.00, 'UPI', 'Failed', 'FT10017', 'Transaction failed'),
(11018, 3002, 3009, 10003, '2024-05-10 13:30:00', 12500.00, 'IMPS', 'Success', 'FT10018', 'Business payment'),
(11019, 3003, 3011, 10004, '2024-05-15 15:50:00', 27500.00, 'NEFT', 'Success', 'FT10019', 'Investment transfer'),
(11020, 3004, 3013, 10005, '2024-05-20 17:00:00', 5000.00, 'UPI', 'Pending', 'FT10020', 'Awaiting confirmation');

-- 11th table : fixed_deposits
CREATE TABLE fixed_deposits (
    fd_id INT PRIMARY KEY,
    customer_id INT,
    account_id BIGINT,
    fd_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    start_date DATE,
    maturity_date DATE,
    tenure_months INT,
    maturity_amount DECIMAL(15,2),
    fd_status VARCHAR(20),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
INSERT INTO fixed_deposits
(fd_id, customer_id, account_id, fd_amount, interest_rate, start_date, maturity_date, tenure_months, maturity_amount, fd_status)
VALUES
(12001, 1001, 3006, 200000.00, 6.50, '2022-01-15', '2025-01-15', 36, 241500.00, 'Matured'),
(12002, 1002, 3017, 150000.00, 6.75, '2022-06-01', '2025-06-01', 36, 182250.00, 'Matured'),
(12003, 1003, 3003, 100000.00, 6.25, '2023-01-10', '2025-01-10', 24, 112500.00, 'Matured'),
(12004, 1004, 3004, 250000.00, 7.00, '2023-03-15', '2026-03-15', 36, 302500.00, 'Active'),
(12005, 1005, 3005, 75000.00, 6.50, '2023-05-01', '2025-05-01', 24, 85500.00, 'Matured'),
(12006, 1006, 3007, 300000.00, 7.25, '2023-07-10', '2026-07-10', 36, 365250.00, 'Active'),
(12007, 1007, 3008, 125000.00, 6.75, '2023-09-01', '2026-09-01', 36, 151250.00, 'Active'),
(12008, 1008, 3009, 50000.00, 6.00, '2023-11-15', '2025-11-15', 24, 56000.00, 'Premature Closed'),
(12009, 1009, 3010, 175000.00, 7.00, '2024-01-01', '2027-01-01', 36, 211750.00, 'Active'),
(12010, 1010, 3011, 225000.00, 7.25, '2024-02-10', '2027-02-10', 36, 273375.00, 'Active'),
(12011, 1011, 3012, 90000.00, 6.50, '2024-03-01', '2026-03-01', 24, 102600.00, 'Active'),
(12012, 1012, 3013, 60000.00, 6.75, '2024-04-15', '2026-04-15', 24, 68400.00, 'Active'),
(12013, 1013, 3014, 110000.00, 6.25, '2024-06-01', '2027-06-01', 36, 132000.00, 'Active'),
(12014, 1014, 3015, 80000.00, 7.00, '2024-08-01', '2025-08-01', 12, 85600.00, 'Matured'),
(12015, 1015, 3016, 140000.00, 7.50, '2024-09-15', '2027-09-15', 36, 171500.00, 'Active');

-- 12th table : customer_support
CREATE TABLE customer_support (
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    account_id BIGINT,
    issue_category VARCHAR(50),
    issue_description VARCHAR(200),
    priority VARCHAR(20),
    ticket_date DATETIME,
    resolution_date DATETIME,
    ticket_status VARCHAR(20),
    resolution_remarks VARCHAR(200),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
INSERT INTO customer_support
(ticket_id, customer_id, account_id, issue_category, issue_description, priority, ticket_date, resolution_date, ticket_status, resolution_remarks)
VALUES
(13001, 1001, 3001, 'Transaction Issue', 'UPI transaction failed but amount deducted', 'High', '2024-01-05 10:30:00', '2024-01-06 15:00:00', 'Resolved', 'Amount refunded'),
(13002, 1002, 3002, 'Card Issue', 'Credit card payment declined', 'Medium', '2024-01-10 11:00:00', '2024-01-12 14:00:00', 'Resolved', 'Card limit updated'),
(13003, 1003, 3003, 'Account Issue', 'Unable to access internet banking', 'High', '2024-01-15 09:30:00', NULL, 'Open', NULL),
(13004, 1004, 3004, 'Loan Issue', 'Request for loan statement', 'Low', '2024-02-01 12:00:00', '2024-02-02 10:00:00', 'Resolved', 'Statement emailed'),
(13005, 1005, 3005, 'Transaction Issue', 'Incorrect transaction amount', 'High', '2024-02-10 13:15:00', NULL, 'In Progress', NULL),
(13006, 1006, 3007, 'Account Issue', 'Request to update registered mobile number', 'Medium', '2024-02-15 10:00:00', '2024-02-17 16:00:00', 'Resolved', 'Mobile number updated'),
(13007, 1007, 3008, 'Card Issue', 'Debit card blocked unexpectedly', 'High', '2024-03-01 14:30:00', NULL, 'Open', NULL),
(13008, 1008, 3009, 'FD Issue', 'Request for fixed deposit maturity details', 'Low', '2024-03-05 11:45:00', '2024-03-06 09:30:00', 'Resolved', 'Maturity details provided'),
(13009, 1009, 3010, 'Transaction Issue', 'ATM cash withdrawal unsuccessful', 'High', '2024-03-10 15:00:00', '2024-03-12 12:00:00', 'Resolved', 'Amount credited back'),
(13010, 1010, 3011, 'Account Issue', 'Request for account statement', 'Low', '2024-04-01 09:00:00', NULL, 'Open', NULL),
(13011, 1011, 3012, 'Loan Issue', 'EMI amount discrepancy', 'High', '2024-04-10 13:30:00', '2024-04-15 17:00:00', 'Resolved', 'EMI details corrected'),
(13012, 1012, 3013, 'Card Issue', 'Credit card replacement request', 'Medium', '2024-05-01 10:15:00', NULL, 'In Progress', NULL),
(13013, 1013, 3014, 'Account Issue', 'Account frozen without notification', 'High', '2024-05-10 16:00:00', NULL, 'Open', NULL),
(13014, 1014, 3015, 'Transaction Issue', 'Duplicate transaction entry', 'Medium', '2024-06-01 11:30:00', '2024-06-03 14:30:00', 'Resolved', 'Duplicate entry reversed'),
(13015, 1015, NULL, 'General Inquiry', 'Request for information about new banking services', 'Low', '2024-06-15 12:00:00', '2024-06-16 10:00:00', 'Resolved', 'Information provided');

