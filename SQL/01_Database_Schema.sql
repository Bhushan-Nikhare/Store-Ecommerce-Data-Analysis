-- 01_Database_Schema.sql
-- Run after the previous numbered SQL file, in order.

-- STORE E-COMMERCE DATA ANALYST PROJECT
-- MySQL 8.0.16+
-- Run this entire script in MySQL Workbench.
-- It creates/rebuilds the Store database, loads sample data, validates it,
-- and runs beginner-to-intermediate business analysis queries.

-- WARNING: The DROP DATABASE statement below deletes an existing database named Store.
-- Comment it out if you need to preserve an existing Store database.
DROP DATABASE IF EXISTS Store;
CREATE DATABASE Store;
USE Store;

SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    city VARCHAR(50),
    signup_date DATE NOT NULL
);
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CHECK (price >= 0), CHECK (stock >= 0)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    delivery_date DATE,
    shipping_city VARCHAR(50),
    order_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CHECK (order_status IN ('Pending','Processing','Shipped','Delivered','Cancelled'))
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    CHECK (quantity > 0), CHECK (unit_price >= 0)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_mode VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CHECK (amount >= 0),
    CHECK (payment_mode IN ('UPI','Credit Card','Debit Card','Net Banking','COD')),
    CHECK (payment_status IN ('Pending','Completed','Failed','Refunded'))
);
CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL,
    review_text VARCHAR(500),
    review_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    UNIQUE (customer_id, product_id),
    CHECK (rating BETWEEN 1 AND 5)
);
CREATE TABLE inventory_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    change_type VARCHAR(30) NOT NULL,
    quantity_changed INT NOT NULL,
    change_date DATE NOT NULL,
    remarks VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    CHECK (quantity_changed <> 0),
    CHECK (change_type IN ('Stock In','Stock Out','Return','Damaged'))
);
SET FOREIGN_KEY_CHECKS = 1;

