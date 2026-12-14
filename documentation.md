# Case Study 2: Hospital Pharmacy & Inventory System

**Domain:** Hospital Management  
**Database:** `hospital_pharmacy_db`  
**Author:** Ghoshana Nitin Patil

---

## 1. Introduction to the Domain

A hospital pharmacy supplies medicines to patients and must keep track of stock, prices, expiry dates, suppliers and sales. Wrong stock records can lead to shortages or expired medicines being sold, so an accurate database is essential.

## 2. Case Study Description & Business Requirements

The hospital pharmacy needs a database system to:

- Store suppliers and medicines with price, stock quantity and expiry date.
- Record customer purchases as sales, where one sale can contain many medicines.
- Identify low-stock and soon-to-expire medicines.
- Prepare reports on best-selling medicines, customer spending, monthly revenue and unsold medicines.

## 3. Database Schema & Table Structure

**Table: `suppliers`**

| Column | Data Type | Constraint |
|:--|:--|:--|
| supplier_id | INT | Primary Key |
| supplier_name | VARCHAR(60) | NOT NULL |
| city | VARCHAR(40) |  |
| phone | VARCHAR(20) |  |

**Table: `medicines`**

| Column | Data Type | Constraint |
|:--|:--|:--|
| medicine_id | INT | Primary Key |
| medicine_name | VARCHAR(60) | NOT NULL |
| category | VARCHAR(40) | NOT NULL |
| unit_price | DECIMAL(8,2) | NOT NULL, CHECK (> 0) |
| stock_qty | INT | NOT NULL, DEFAULT 0 |
| expiry_date | DATE | NOT NULL |
| supplier_id | INT | Foreign Key → suppliers |
| manufacturer | VARCHAR(60) | Added using ALTER |

**Table: `customers`**

| Column | Data Type | Constraint |
|:--|:--|:--|
| customer_id | INT | Primary Key |
| customer_name | VARCHAR(60) | NOT NULL |
| phone | VARCHAR(15) |  |
| city | VARCHAR(40) |  |

**Table: `sales`**

| Column | Data Type | Constraint |
|:--|:--|:--|
| sale_id | INT | Primary Key |
| customer_id | INT | Foreign Key → customers |
| sale_date | DATE | NOT NULL |
| payment_mode | VARCHAR(20) | NOT NULL |

**Table: `sale_items`**

| Column | Data Type | Constraint |
|:--|:--|:--|
| item_id | INT | Primary Key |
| sale_id | INT | Foreign Key → sales |
| medicine_id | INT | Foreign Key → medicines |
| quantity | INT | NOT NULL, CHECK (> 0) |

**Relationships**

- One supplier supplies many medicines (1 : N).
- One customer can have many sales (1 : N).
- One sale has many items (1 : N).
- Sales and medicines are many-to-many, connected through the `sale_items` table.

## 4. DDL Commands (CREATE, ALTER, DROP)

File: `DDL.sql`

```sql
DROP DATABASE IF EXISTS hospital_pharmacy_db;
CREATE DATABASE hospital_pharmacy_db;
USE hospital_pharmacy_db;

CREATE TABLE suppliers (
    supplier_id    INT PRIMARY KEY,
    supplier_name  VARCHAR(60) NOT NULL,
    city           VARCHAR(40),
    phone          VARCHAR(15)
);

CREATE TABLE medicines (
    medicine_id    INT PRIMARY KEY,
    medicine_name  VARCHAR(60) NOT NULL,
    category       VARCHAR(40) NOT NULL,
    unit_price     DECIMAL(8,2) NOT NULL CHECK (unit_price > 0),
    stock_qty      INT NOT NULL DEFAULT 0,
    expiry_date    DATE NOT NULL,
    supplier_id    INT NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

CREATE TABLE customers (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(60) NOT NULL,
    phone          VARCHAR(15),
    city           VARCHAR(40)
);

CREATE TABLE sales (
    sale_id       INT PRIMARY KEY,
    customer_id   INT NOT NULL,
    sale_date     DATE NOT NULL,
    payment_mode  VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE sale_items (
    item_id      INT PRIMARY KEY,
    sale_id      INT NOT NULL,
    medicine_id  INT NOT NULL,
    quantity     INT NOT NULL CHECK (quantity > 0),
    FOREIGN KEY (sale_id)     REFERENCES sales(sale_id),
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
);

-- ---------- ALTER examples ----------
ALTER TABLE medicines ADD COLUMN manufacturer VARCHAR(60);
ALTER TABLE suppliers MODIFY COLUMN phone VARCHAR(20);

-- ---------- DROP example ----------
CREATE TABLE temp_demo (id INT);
DROP TABLE temp_demo;

```

## 5. DML Commands (INSERT, UPDATE, DELETE)

File: `DML.sql`

```sql
USE hospital_pharmacy_db;

INSERT INTO suppliers VALUES
(1,'HealthPlus Distributors','Pune','9811000001'),
(2,'MediCare Suppliers','Mumbai','9811000002'),
(3,'Sai Pharma','Nashik','9811000003'),
(4,'Global Lifesciences','Hyderabad','9811000004');

INSERT INTO medicines (medicine_id,medicine_name,category,unit_price,stock_qty,expiry_date,supplier_id) VALUES
(201,'Paracetamol 500mg','Analgesic',2.50,500,'2027-08-31',1),
(202,'Amoxicillin 250mg','Antibiotic',8.00,300,'2027-03-15',2),
(203,'Cetirizine 10mg','Antihistamine',3.00,400,'2027-01-20',1),
(204,'Pantoprazole 40mg','Antacid',6.50,250,'2026-12-31',3),
(205,'Metformin 500mg','Antidiabetic',4.00,600,'2027-10-10',2),
(206,'Amlodipine 5mg','Cardiac',5.50,20,'2027-05-05',3),
(207,'Azithromycin 500mg','Antibiotic',22.00,15,'2026-11-30',2),
(208,'Cough Syrup 100ml','Cough & Cold',85.00,120,'2027-06-30',1),
(209,'Vitamin C 500mg','Supplement',3.50,800,'2028-02-28',4),
(210,'Insulin Pen','Antidiabetic',450.00,40,'2027-02-14',4);

INSERT INTO customers VALUES
(1,'Ramesh Kamble','9822000001','Pimpri'),
(2,'Sunita Rane','9822000002','Pune'),
(3,'Dinesh Shah','9822000003','Pimpri'),
(4,'Pallavi Joshi','9822000004','Nashik'),
(5,'Omkar Deshpande','9822000005','Pune'),
(6,'Rekha Nikam','9822000006','Pimpri');

INSERT INTO sales VALUES
(3001,1,'2026-11-01','Cash'),
(3002,2,'2026-11-03','UPI'),
(3003,3,'2026-11-05','Card'),
(3004,1,'2026-11-10','UPI'),
(3005,4,'2026-11-15','Cash'),
(3006,5,'2026-11-20','Card'),
(3007,2,'2026-12-02','UPI'),
(3008,3,'2026-12-06','Cash');

INSERT INTO sale_items VALUES
(1,3001,201,10),(2,3001,203,5),
(3,3002,202,6),(4,3002,201,10),
(5,3003,205,30),(6,3003,206,10),
(7,3004,208,2),(8,3004,203,20),
(9,3005,204,14),(10,3005,201,15),
(11,3006,210,1),(12,3006,205,30),
(13,3007,207,3),(14,3007,208,1),
(15,3008,202,10),(16,3008,203,10);

-- ---------- UPDATE examples ----------
UPDATE medicines SET stock_qty = stock_qty + 100 WHERE medicine_id = 206;  -- restock
UPDATE medicines SET unit_price = unit_price * 1.05 WHERE category = 'Antibiotic' AND medicine_id = 202; -- 5% price rise

-- ---------- DELETE example (insert a dummy row, then remove it) ----------
INSERT INTO customers VALUES (99,'Test Customer','0000000000','Pune');
DELETE FROM customers WHERE customer_id = 99;

```

## 6. SQL Questions, Solutions & Outputs

File: `Queries.sql`

### Q1. List medicines whose stock is below 50 units (need re-ordering).

```sql
SELECT medicine_name, stock_qty FROM medicines WHERE stock_qty < 50;
```

**Explanation:** The WHERE clause shows medicines whose stock_qty is below 50, which need to be re-ordered.

**Output:**

![Q1 Output](screenshots/q1.png)

### Q2. Show medicines that are already expired or will expire within the next 60 days.

```sql
--     (result depends on the date you run it)
SELECT medicine_name, expiry_date FROM medicines
WHERE expiry_date <= DATE_ADD(CURDATE(), INTERVAL 60 DAY)
ORDER BY expiry_date;
```

**Explanation:** CURDATE() gives today's date and DATE_ADD adds 60 days; medicines expiring on or before that date (including already expired ones) are listed. The output depends on the date of execution.

**Output:**

![Q2 Output](screenshots/q2.png)

### Q3. Display each medicine with its supplier name.

```sql
SELECT m.medicine_name, s.supplier_name, s.city
FROM medicines m JOIN suppliers s ON m.supplier_id = s.supplier_id;
```

**Explanation:** An INNER JOIN connects medicines and suppliers through supplier_id to show each medicine with its supplier.

**Output:**

![Q3 Output](screenshots/q3.png)

### Q4. Find the number of medicines and the average price in each category.

```sql
SELECT category, COUNT(*) AS total_medicines, ROUND(AVG(unit_price),2) AS avg_price
FROM medicines GROUP BY category;
```

**Explanation:** GROUP BY category with COUNT and AVG gives the number of medicines and average price of every category.

**Output:**

![Q4 Output](screenshots/q4.png)

### Q5. Calculate the total bill amount of every sale.

```sql
SELECT s.sale_id, SUM(si.quantity * m.unit_price) AS bill_amount
FROM sales s
JOIN sale_items si ON s.sale_id = si.sale_id
JOIN medicines m ON si.medicine_id = m.medicine_id
GROUP BY s.sale_id;
```

**Explanation:** Sales, sale_items and medicines are joined; quantity x unit_price is summed for every sale to get the bill amount.

**Output:**

![Q5 Output](screenshots/q5.png)

### Q6. Find the top 3 best-selling medicines by quantity sold.

```sql
SELECT m.medicine_name, SUM(si.quantity) AS total_qty_sold
FROM sale_items si JOIN medicines m ON si.medicine_id = m.medicine_id
GROUP BY m.medicine_id, m.medicine_name
ORDER BY total_qty_sold DESC
LIMIT 3;
```

**Explanation:** Quantities are summed per medicine, sorted in descending order, and LIMIT 3 keeps the top three.

**Output:**

![Q6 Output](screenshots/q6.png)

### Q7. Show total spending of every customer (0 for customers with no purchase).

```sql
SELECT c.customer_name, COALESCE(SUM(si.quantity * m.unit_price),0) AS total_spent
FROM customers c
LEFT JOIN sales s       ON c.customer_id = s.customer_id
LEFT JOIN sale_items si ON s.sale_id = si.sale_id
LEFT JOIN medicines m   ON si.medicine_id = m.medicine_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;
```

**Explanation:** LEFT JOINs keep all customers; COALESCE replaces NULL with 0 for customers who bought nothing.

**Output:**

![Q7 Output](screenshots/q7.png)

### Q8. Find medicines that have never been sold.

```sql
SELECT medicine_name FROM medicines
WHERE medicine_id NOT IN (SELECT medicine_id FROM sale_items);
```

**Explanation:** The subquery lists all medicine_ids present in sale_items; NOT IN returns medicines that are not in that list.

**Output:**

![Q8 Output](screenshots/q8.png)

### Q9. Show month-wise total sales revenue.

```sql
SELECT DATE_FORMAT(s.sale_date,'%Y-%m') AS sale_month,
       SUM(si.quantity * m.unit_price)  AS monthly_revenue
FROM sales s
JOIN sale_items si ON s.sale_id = si.sale_id
JOIN medicines m   ON si.medicine_id = m.medicine_id
GROUP BY sale_month ORDER BY sale_month;
```

**Explanation:** DATE_FORMAT converts the sale date to year-month, and SUM gives the revenue of each month.

**Output:**

![Q9 Output](screenshots/q9.png)

### Q10. List medicines priced above the average price of their own category.

```sql
SELECT m.medicine_name, m.category, m.unit_price
FROM medicines m
WHERE m.unit_price > (SELECT AVG(unit_price) FROM medicines WHERE category = m.category);
```

**Explanation:** A correlated subquery calculates the average price of the same category for each row; medicines above that average are returned.

**Output:**

![Q10 Output](screenshots/q10.png)

## 7. Conclusion

This case study covered an inventory and sales database with ten queries on stock alerts, multi-table joins, LEFT JOIN, date functions and subqueries. It helps the pharmacy avoid stock shortages and the sale of expired medicines.
