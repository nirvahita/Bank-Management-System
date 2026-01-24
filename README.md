# 🏦 Smart Bank Management System  
### Understanding Customer and Branch Performance using SQL

## 📌 Project Overview
The **Smart Bank Management System** is a SQL-based database project designed to manage and analyze core banking data such as customers, branches, accounts, and loans.  
The project focuses on extracting meaningful business insights using structured queries to evaluate customer behavior, loan distribution, and branch-level performance.

This system helps simulate real-world banking operations and demonstrates how relational databases support data-driven decision-making in the financial sector.

---

## 🎯 Objectives
- Maintain structured records of customers, branches, accounts, and loans  
- Identify customers holding multiple accounts or loans  
- Analyze branch-wise deposits, assets, and loan disbursement  
- Detect high-value customers and top borrowers  
- Support banking decisions using optimized SQL queries  

---

## 🗄️ Database Schema
The database consists of the following tables:

- **Customer** – Stores customer details  
- **Branch** – Contains branch information  
- **Account** – Maintains account numbers and balances  
- **Loan** – Stores loan details and amounts  
- **Depositor** – Maps customers to accounts  
- **Borrower** – Maps customers to loans  

The schema is designed using primary and foreign keys to accurately represent real-world banking relationships.

📌 **ER Diagram:**  
![ER Diagram](ER_diagram.png)

---

## 🛠️ Tech Stack
- **Database Language:** SQL  
- **Concepts Used:**  
  - Joins (INNER, LEFT)  
  - Aggregation (SUM, COUNT)  
  - GROUP BY, HAVING  
  - ORDER BY  
  - Subqueries  
- **Tools:** MySQL / SQL Workbench (or equivalent)

---

## ✨ Key Features & Queries Implemented
- Identify customers with both deposit accounts and loans  
- Find branch-wise total account balances  
- Detect top 3 borrowers based on loan amount  
- Identify customers with multiple loans  
- Analyze cross-branch customers (account in one branch, loan in another)  
- Generate complete customer financial summaries  

---

## 📊 Sample SQL Query
### Branch-wise Total Account Balance
```sql
SELECT branch_name, SUM(balance) AS total_balance
FROM Account
GROUP BY branch_name
ORDER BY total_balance DESC;
