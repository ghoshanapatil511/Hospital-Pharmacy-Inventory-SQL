-- Name       : Ghoshana Nitin Patil
-- Case Study : Hospital Pharmacy & Inventory
-- File       : DDL (Data Definition Language)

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

