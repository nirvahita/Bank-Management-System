create database BAANK;
use BAANK;
drop DATABASE BAANK;

create table Branch(
branch_name varchar(20) Primary Key,
branch_city varchar(50),
assets varchar(20));

create table Customer(
cust_name varchar(30) Primary key,
cust_street varchar(40),
cust_city varchar(20));

create table Account(
Acc_no int primary key,
branch_name varchar(20), foreign key(branch_name) references Branch(branch_name),
balance int);

create table Depositor(
cust_name varchar(30),
Acc_no int,
foreign key(cust_name) references Customer(cust_name),
foreign key(Acc_no) references Account(Acc_no));

create table Loan(
loan_no int primary key,
branch_name varchar(20), 
foreign key(branch_name) references Branch(branch_name),
amount int);

create table Borrower(
cust_name varchar(30),
loan_no int,
foreign key(cust_name) references Customer(cust_name),
foreign key(loan_no) references Loan(loan_no));

INSERT INTO Branch (branch_name, branch_city, assets) VALUES
('Akurdi', 'Pune', 200000),
('Nigdi', 'Pune', 150000),
('ShivajiNagar', 'Pune', 180000),
('MGRoad', 'Pune', 220000),
('FCroad', 'Pune', 100000);


-- Insert into Customer (with cust_city restricted to Pune)
INSERT INTO Customer (cust_name, cust_street, cust_city) VALUES
('Ramesh', 'Main Street', 'Pune'),
('Suresh', 'Karve Road', 'Pune'),
('Priya', 'Camp', 'Pune'),
('Pooja', 'Nigdi Chowk', 'Pune'),
('Amit', 'Baner', 'Pune'),
('Neha', 'Viman Nagar', 'Pune'),
('Preeti', 'Akurdi', 'Pune'),
('Vikas', 'ShivajiNagar', 'Pune'),
('Rahul', 'MG Road', 'Pune'),
('Sunita', 'Deccan Gymkhana', 'Pune'),
('Raj', 'Juhu', 'Pune'),
('Anita', 'Bund Garden Road', 'Pune'),
('Rohan', 'Pimpri', 'Pune'),
('Sneha', 'FC Road', 'Pune'),
('Bharat', 'Lonavala Road', 'Pune'),
('Geeta', 'Vile Parle', 'Pune');

-- Insert into Account
INSERT INTO Account (Acc_no, branch_name, balance) VALUES
(1001, 'Akurdi', 15000),
(1002, 'Nigdi', 8000),
(1003, 'ShivajiNagar', 20000),
(1004, 'MGRoad', 3000),
(1005, 'Akurdi', 12000),
(1006, 'Nigdi', 25000),
(1007, 'FCroad', 6000),
(1008, 'Akurdi', 17000),
(1009, 'MGRoad', 50000),
(1010, 'FCroad', 9000),
(1011, 'ShivajiNagar', 75000),
(1012, 'Akurdi', 2500),
(1013, 'MGRoad', 1500),
(1014, 'Nigdi', 35000),
(1015, 'FCroad', 45000),
(1016, 'Akurdi', 80000),
(1017, 'ShivajiNagar', 1000);

-- Insert into Depositor
INSERT INTO Depositor (cust_name, Acc_no) VALUES
('Ramesh', 1001),
('Suresh', 1002),
('Priya', 1003),
('Pooja', 1004),
('Amit', 1005),
('Neha', 1006),
('Preeti', 1007),
('Vikas', 1008),
('Sunita', 1009),
('Raj', 1010),
('Rahul', 1002),
('Anita', 1011),
('Ramesh', 1012),
('Rohan', 1013),
('Sneha', 1014),
('Bharat', 1015),
('Geeta', 1016),
('Rahul', 1017);

-- Insert into Loan
INSERT INTO Loan (loan_no, branch_name, amount) VALUES
(2001, 'Akurdi', 15000),
(2002, 'Nigdi', 9000),
(2003, 'ShivajiNagar', 18000),
(2004, 'MGRoad', 25000),
(2005, 'Akurdi', 13000),
(2006, 'Nigdi', 5000),
(2007, 'Akurdi', 14000),
(2008, 'FCroad', 7000),
(2009, 'Akurdi', 20000),
(2010, 'FCroad', 10000),
(2011, 'ShivajiNagar', 50000),
(2012, 'Nigdi', 120000),
(2013, 'Akurdi', 80000),
(2014, 'MGRoad', 3000),
(2015, 'FCroad', 90000);

-- Insert into Borrower
INSERT INTO Borrower (cust_name, loan_no) VALUES
('Ramesh', 2001),
('Suresh', 2002),
('Priya', 2003),
('Pooja', 2004),
('Amit', 2005),
('Neha', 2006),
('Preeti', 2007),
('Vikas', 2008),
('Rahul', 2001),
('Sunita', 2009),
('Raj', 2010),
('Anita', 2011),
('Rohan', 2012),
('Suresh', 2013),
('Geeta', 2014),
('Sneha', 2015);

#Question 1: Find the names of all customers who have an account at a specific branch.
SELECT A.branch_name,D.cust_name
FROM Account A 
JOIN Depositor D ON A.Acc_no = D.Acc_no
WHERE branch_name='Akurdi';

#Question 2: Find the names of all customers who have a loan from a specific branch.
SELECT DISTINCT C.cust_name, L.branch_name, L.amount
FROM Customer C
JOIN Borrower B ON C.cust_name = B.cust_name
JOIN Loan L ON B.loan_no = L.loan_no;
#WHERE L.branch_name = 'FCroad';

#Question 3: Display the names of those customers who are associated with the bank in such a way that they maintain at least one deposit account while simultaneously having an active loan, thereby showing customers engaged in both savings and borrowing activities.
SELECT DISTINCT C.cust_name
FROM Customer C
JOIN Depositor D ON C.cust_name = D.cust_name
JOIN Borrower B ON C.cust_name = B.cust_name;

#Question4: List all customers with their account balance
SELECT C.cust_name, A.Acc_no, A.balance
FROM Customer C
JOIN Depositor D ON C.cust_name = D.cust_name
JOIN Account A ON D.Acc_no = A.Acc_no
ORDER BY A.balance DESC;



#Question 5. Find the total balance of accounts at each branch.
SELECT branch_name, SUM(balance) AS total_balance
FROM Account
GROUP BY branch_name
ORDER BY total_balance DESC;

#Question 6: Get the top 3 customers with the highest loan amounts.
SELECT C.cust_name, L.loan_no, L.amount
FROM Customer C
JOIN Borrower B ON C.cust_name = B.cust_name
JOIN Loan L ON B.loan_no = L.loan_no
ORDER BY L.amount DESC
LIMIT 3;


#Question 7:Get the branch with the highest total loan disbursement.
SELECT branch_name, SUM(amount) AS total_loan_disbursed
FROM Loan
GROUP BY branch_name
ORDER BY total_loan_disbursed DESC
LIMIT 1;

#Question8 :List each customer’s total deposits and total loan amount (if any).
SELECT C.cust_name,
         SUM(DISTINCT A.balance)AS total_deposits,
		 SUM(DISTINCT L.amount) AS total_loans
FROM Customer C
LEFT JOIN Depositor D ON C.cust_name = D.cust_name
LEFT JOIN Account A ON D.Acc_no = A.Acc_no
LEFT JOIN Borrower B ON C.cust_name = B.cust_name
LEFT JOIN Loan L ON B.loan_no = L.loan_no
GROUP BY C.cust_name
ORDER BY total_loans DESC, total_deposits DESC;

#Que 9 :Display the names of customers who have taken more than one loan, along with the total loan amount they have borrowed. Show only such multi-loan customers and arrange the results in descending order of their total borrowings so that the highest indebted customers appear first.
SELECT C.cust_name, SUM(L.amount) AS total_loans
FROM Customer C
JOIN Borrower B ON C.cust_name = B.cust_name
JOIN Loan L ON B.loan_no = L.loan_no
GROUP BY C.cust_name
HAVING COUNT(L.loan_no) > 1
ORDER BY total_loans DESC;

#Que 10 : Find the names of all customers who maintain an account in one branch but have taken a loan from a different branch. For each such customer, display their name, the branch where their account is held along with the account balance, and the branch from which they have borrowed the loan along with the loan amount. 
SELECT 
    C.cust_name,
    A.branch_name AS account_branch,
    A.balance AS account_balance,
    L.branch_name AS loan_branch,
    L.amount AS loan_amount
FROM Customer C
INNER JOIN Depositor D 
    ON C.cust_name = D.cust_name
INNER JOIN Account A 
    ON D.Acc_no = A.Acc_no
INNER JOIN Borrower B 
    ON C.cust_name = B.cust_name
INNER JOIN Loan L 
    ON B.loan_no = L.loan_no
WHERE A.branch_name <> L.branch_name;







#Question 12:Find the customer names who have taken a loan greater than the average loan amount of their respective branch. Display customer name, branch name, and loan amount.
SELECT C.cust_name,
       SUM(DISTINCT A.balance) AS total_deposits,
	   SUM(DISTINCT L.amount) AS total_loans
FROM Customer C
LEFT JOIN Depositor D ON C.cust_name = D.cust_name
LEFT JOIN Account A ON D.Acc_no = A.Acc_no
LEFT JOIN Borrower B ON C.cust_name = B.cust_name
LEFT JOIN Loan L ON B.loan_no = L.loan_no
GROUP BY C.cust_name
ORDER BY total_loans DESC, total_deposits DESC;

