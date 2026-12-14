-- Name       : Ghoshana Nitin Patil
-- Case Study : Hospital Pharmacy & Inventory
-- File       : DML (Data Manipulation Language)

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

