<div align="center">

# 💊 Hospital Pharmacy & Inventory System

### Hospital Management · SQL Case Study 2

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white) ![Database](https://img.shields.io/badge/Database-hospital__pharmacy__db-success?style=for-the-badge) ![Questions](https://img.shields.io/badge/Questions-10-orange?style=for-the-badge) ![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

<br>

[![DDL](https://img.shields.io/badge/DDL-View-1f6feb?style=for-the-badge)](DDL.sql) [![DML](https://img.shields.io/badge/DML-View-2da44e?style=for-the-badge)](DML.sql) [![Queries](https://img.shields.io/badge/Queries-View-fb8500?style=for-the-badge)](Queries.sql)

[![Documentation](https://img.shields.io/badge/Documentation-Read-8250df?style=for-the-badge)](documentation.md) [![Screenshots](https://img.shields.io/badge/Screenshots-See-e5534b?style=for-the-badge)](screenshots)

</div>

---

## 🧾 Project Overview

This project is a **SQL case study on Hospital Management**. It designs a relational database for a hospital pharmacy to manage suppliers, medicines, customers, sales and stock. The project includes table creation (DDL), sample data (DML), 10 practical SQL queries with solutions, output screenshots and complete documentation.

| | |
|:--|:--|
| 🏥 **Domain** | Hospital Management |
| 📌 **Case Study** | 2 - Pharmacy & Inventory |
| 🗄️ **Tables** | 5 |
| ❓ **SQL Questions** | 10 |

---

## 🛠️ Tools & Technologies

| Tool | Usage |
|:--|:--|
| **MySQL 8.0** | Relational database management system |
| **MySQL Workbench** | Writing and running SQL queries |
| **SQL** | DDL, DML and query writing |
| **Git & GitHub** | Version control and project submission |
| **Markdown** | Documentation and README |

---

## 📖 Introduction

A hospital pharmacy supplies medicines to patients and must keep track of stock, prices, expiry dates, suppliers and sales. Wrong stock records can lead to shortages or expired medicines being sold, so an accurate database is essential.

---

## 🎯 Case Study Description & Business Requirements

- ✅ Store **suppliers and medicines** with price, stock quantity and expiry date.
- ✅ Record **customer purchases as sales**, where one sale can contain many medicines.
- ✅ Identify **low-stock and soon-to-expire** medicines.
- ✅ Prepare reports on **best sellers, customer spending, monthly revenue and unsold medicines**.

---

## 🗂️ Database Schema

| 📋 Table | 🔑 Primary Key | 🔗 Foreign Key |
|:--|:--|:--|
| `suppliers` | supplier_id | - |
| `medicines` | medicine_id | suppliers (supplier_id) |
| `customers` | customer_id | - |
| `sales` | sale_id | customers (customer_id) |
| `sale_items` | item_id | sales (sale_id), medicines (medicine_id) |

### 🔗 Relationships

- One supplier supplies **many** medicines (1 : N).
- One customer can have **many** sales (1 : N).
- One sale has **many** items (1 : N).
- Sales and medicines are **many-to-many**, connected through `sale_items`.

### 📊 Sample Data

| Table | Records |
|:--|:--:|
| suppliers | 4 |
| medicines | 10 |
| customers | 6 |
| sales | 8 |
| sale_items | 16 |

---

## 📈 Business Insights

Insights drawn from the sample data of this database:

- 💰 **Revenue:** Total pharmacy sales are **₹1,483.90**: ₹1,218.90 in November and ₹265.00 in December 2026.
- 🏆 **Best seller:** **Metformin 500mg** is the most sold medicine with **60 units**.
- 👑 **Top customer:** **Omkar Deshpande** spent the most (**₹570.00**).
- ⚠️ **Low stock:** Azithromycin 500mg (15 units) and Insulin Pen (40 units) are below 50 units and should be re-ordered.
- 🕒 **Expiry alert:** Azithromycin 500mg has already expired (30 Nov 2026) and Pantoprazole 40mg expires on 31 Dec 2026.
- 📦 **Unsold stock:** Vitamin C 500mg (800 units in stock) has never been sold.
- 👤 **Inactive customer:** 1 registered customer has not made any purchase.

> These figures come from the sample data and may change if you edit the records. Expiry results depend on the date on which the query is run.

---

## 📁 Repository Files

| 📄 File | 🎯 Purpose |
|:--|:--|
| [`DDL.sql`](DDL.sql) | **Data Definition Language**: CREATE, ALTER, DROP |
| [`DML.sql`](DML.sql) | **Data Manipulation Language**: INSERT, UPDATE, DELETE |
| [`Queries.sql`](Queries.sql) | **10 SQL practical questions** with solutions |
| [`documentation.md`](documentation.md) | Complete documentation of this case study |
| [`screenshots/`](screenshots) | Output screenshots of all queries |

---

## 🗃️ Project Structure

```
Hospital-Pharmacy-Inventory-SQL/
│
├── README.md              → Project overview (this file)
├── DDL.sql                → CREATE, ALTER, DROP commands
├── DML.sql                → INSERT, UPDATE, DELETE commands
├── Queries.sql            → 10 SQL practical questions
├── documentation.md       → Complete documentation
│
└── screenshots/           → Query output screenshots
    ├── q1.png
    ├── q2.png
    └── ... q10.png
```

---

## ❓ 10 SQL Practical Questions

| # | Question |
|:--:|:--|
| **Q1** | List medicines whose stock is below 50 units (need re-ordering). |
| **Q2** | Show medicines that are already expired or will expire within the next 60 days. |
| **Q3** | Display each medicine with its supplier name. |
| **Q4** | Find the number of medicines and the average price in each category. |
| **Q5** | Calculate the total bill amount of every sale. |
| **Q6** | Find the top 3 best-selling medicines by quantity sold. |
| **Q7** | Show total spending of every customer (0 for customers with no purchase). |
| **Q8** | Find medicines that have never been sold. |
| **Q9** | Show month-wise total sales revenue. |
| **Q10** | List medicines priced above the average price of their own category. |

---

## 🧠 SQL Concepts Covered

`CREATE` · `ALTER` · `DROP` · `INSERT` · `UPDATE` · `DELETE` · `JOIN` · `LEFT JOIN` · `GROUP BY` · `ORDER BY` · `LIMIT` · `COUNT` · `SUM` · `AVG` · `CURDATE` · `DATE_ADD` · `DATE_FORMAT` · `COALESCE` · `NOT IN` · Correlated subquery

---

## ▶️ How to Run

1. 🖥️ Open **MySQL Workbench** and connect to your local instance.
2. 🏗️ Run **`DDL.sql`** to create the database and tables.
3. 📥 Run **`DML.sql`** to insert the sample records.
4. 🔍 Run **`Queries.sql`** and execute each query one by one (`Ctrl + Enter`).

> ⚠️ Always run the files in this order: **DDL → DML → Queries**.

---

## 🏁 Conclusion

This case study covered an inventory and sales database with ten queries on stock alerts, multi-table joins, date functions and subqueries. It helps the pharmacy avoid stock shortages and expired medicines.

---

## 👩‍💻 Author

| | |
|:--|:--|
| **Name** | Ghoshana Nitin Patil |
| **GitHub** | [ghoshanapatil511](https://github.com/ghoshanapatil511) |

---

<div align="center">

⭐ **Thank you for visiting this repository!** ⭐

Made with ❤️ by **Ghoshana Nitin Patil**

</div>
