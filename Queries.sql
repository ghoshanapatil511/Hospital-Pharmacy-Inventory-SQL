-- Name       : Ghoshana Nitin Patil
-- Case Study : Hospital Pharmacy & Inventory
-- File       : Queries (10 Practical Questions)

USE hospital_pharmacy_db;

-- Q1. List medicines whose stock is below 50 units (need re-ordering).
SELECT medicine_name, stock_qty FROM medicines WHERE stock_qty < 50;

-- Q2. Show medicines that are already expired or will expire within the next 60 days.
--     (result depends on the date you run it)
SELECT medicine_name, expiry_date FROM medicines
WHERE expiry_date <= DATE_ADD(CURDATE(), INTERVAL 60 DAY)
ORDER BY expiry_date;

-- Q3. Display each medicine with its supplier name.
SELECT m.medicine_name, s.supplier_name, s.city
FROM medicines m JOIN suppliers s ON m.supplier_id = s.supplier_id;

-- Q4. Find the number of medicines and the average price in each category.
SELECT category, COUNT(*) AS total_medicines, ROUND(AVG(unit_price),2) AS avg_price
FROM medicines GROUP BY category;

-- Q5. Calculate the total bill amount of every sale.
SELECT s.sale_id, SUM(si.quantity * m.unit_price) AS bill_amount
FROM sales s
JOIN sale_items si ON s.sale_id = si.sale_id
JOIN medicines m ON si.medicine_id = m.medicine_id
GROUP BY s.sale_id;

-- Q6. Find the top 3 best-selling medicines by quantity sold.
SELECT m.medicine_name, SUM(si.quantity) AS total_qty_sold
FROM sale_items si JOIN medicines m ON si.medicine_id = m.medicine_id
GROUP BY m.medicine_id, m.medicine_name
ORDER BY total_qty_sold DESC
LIMIT 3;

-- Q7. Show total spending of every customer (0 for customers with no purchase).
SELECT c.customer_name, COALESCE(SUM(si.quantity * m.unit_price),0) AS total_spent
FROM customers c
LEFT JOIN sales s       ON c.customer_id = s.customer_id
LEFT JOIN sale_items si ON s.sale_id = si.sale_id
LEFT JOIN medicines m   ON si.medicine_id = m.medicine_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- Q8. Find medicines that have never been sold.
SELECT medicine_name FROM medicines
WHERE medicine_id NOT IN (SELECT medicine_id FROM sale_items);

-- Q9. Show month-wise total sales revenue.
SELECT DATE_FORMAT(s.sale_date,'%Y-%m') AS sale_month,
       SUM(si.quantity * m.unit_price)  AS monthly_revenue
FROM sales s
JOIN sale_items si ON s.sale_id = si.sale_id
JOIN medicines m   ON si.medicine_id = m.medicine_id
GROUP BY sale_month ORDER BY sale_month;

-- Q10. List medicines priced above the average price of their own category.
SELECT m.medicine_name, m.category, m.unit_price
FROM medicines m
WHERE m.unit_price > (SELECT AVG(unit_price) FROM medicines WHERE category = m.category);
