-- Customer Order Management Database Schema
-- Sevdenur Kebabcı

CREATE DATABASE IF NOT EXISTS customer_order_management;
USE customer_order_management;

-- =========================
-- TABLE: user
-- =========================
CREATE TABLE user (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  mail VARCHAR(200) NOT NULL,
  password VARCHAR(20) NOT NULL
);

INSERT INTO user (name, mail, password) VALUES
('User', 'user@hotmail.com', '123');

-- =========================
-- TABLE: customer
-- =========================
CREATE TABLE customer (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  type ENUM('PERSON', 'COMPANY') NOT NULL,
  phone VARCHAR(20),
  mail VARCHAR(100),
  address TEXT
);

INSERT INTO customer (name, type, phone, mail, address) VALUES
('Test Customer', 'PERSON', '05110101111', 'test_customer@hotmail.com', 'İstanbul'),
('Test Customer2', 'COMPANY', '05057771717', 'customer2@hotmail.com', 'Kocaeli');

-- =========================
-- TABLE: product
-- =========================
CREATE TABLE product (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  code VARCHAR(100) NOT NULL,
  price INT NOT NULL,
  stock INT NOT NULL
);

INSERT INTO product (name, code, price, stock) VALUES
('IPhone 15 Plus', 'ip_15_plus', 5000, 13),
('IPhone 16 Pro Max', 'ip_16_pro_max', 7000, 19),
('Samsung Galaxy A36', 'sams_g_a36', 4000, 34),
('Apple USB C Kablo 2M', 'apple_usb_c_cable_2m', 500, 48),
('Lenovo Thinkpad', 'lenovo_thinkpad', 15000, 0);

-- =========================
-- TABLE: basket
-- =========================
CREATE TABLE basket (
  id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  FOREIGN KEY (product_id) REFERENCES product(id)
);

INSERT INTO basket (product_id) VALUES (4);

-- =========================
-- TABLE: card
-- =========================
CREATE TABLE card (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  product_id INT NOT NULL,
  price INT NOT NULL,
  date DATE NOT NULL,
  note TEXT,
  FOREIGN KEY (customer_id) REFERENCES customer(id),
  FOREIGN KEY (product_id) REFERENCES product(id)
);

INSERT INTO card (customer_id, product_id, price, date, note) VALUES
(2, 1, 5000, '2025-10-21', 'Test siparişi');
