/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 05 - Exercise 05 (Exercises A, B, C)
 * Date: 2026-12-19
 */

-- Setup: same structure as shop_db from Week 04, in a separate database
-- so the Week 04 data is not changed. The script can be re-run safely.
DROP DATABASE IF EXISTS shop_week5;
CREATE DATABASE shop_week5 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop_week5;

CREATE TABLE categories (
    category_id    INT AUTO_INCREMENT PRIMARY KEY,
    category_name  VARCHAR(50) NOT NULL UNIQUE,
    description    TEXT
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id    INT AUTO_INCREMENT PRIMARY KEY,
    product_name  VARCHAR(100) NOT NULL,
    description   TEXT,
    price         DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock_qty     INT NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    is_active     TINYINT(1) NOT NULL DEFAULT 1,
    category_id   INT NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO categories (category_name, description) VALUES
('Smartphones', 'Mobile phones'),
('Laptops',     'Notebook computers'),
('Audio',       'Headphones and speakers'),
('Accessories', 'Cables, cases and other items');

-- ============================================================
-- EXERCISE A: Basic CRUD
-- ============================================================

-- INSERT: add 10 products across different categories
INSERT INTO products (product_name, description, price, stock_qty, is_active, category_id) VALUES
('iPhone 15',          'Apple smartphone 128GB',             799.00,  25, 1, 1),
('Samsung Galaxy S24', 'Android flagship phone',             749.00,  30, 1, 1),
('MacBook Pro 14',     'Apple laptop with M3 Pro chip',     1999.00,  10, 1, 2),
('Dell XPS 13',        'Ultra-thin Windows laptop',         1299.00,  12, 1, 2),
('AirPods Pro',        'Wireless noise cancelling earbuds',  249.00,  50, 1, 3),
('Sony WH-1000XM5',    'Over-ear wireless headphones',       399.00,  20, 1, 3),
('USB-C Cable',        '1 meter braided cable',               12.50, 200, 1, 4),
('Logitech MX Mouse',  'Wireless ergonomic mouse',            59.00,  40, 1, 4),
('Bluetooth Speaker',  'Portable waterproof speaker',         89.00,  35, 1, 3),
('Old Phone Case',     'Discontinued product',                 5.00,   0, 0, 4);

-- SELECT with WHERE: expensive products (price greater than 500)
SELECT product_name, price FROM products WHERE price > 500;

-- BETWEEN: products priced from 50 to 400
SELECT product_name, price FROM products WHERE price BETWEEN 50 AND 400;

-- LIKE: names that contain "Pro"
SELECT product_name FROM products WHERE product_name LIKE '%Pro%';

-- IN: products from categories 1 and 4
SELECT product_name, category_id FROM products WHERE category_id IN (1, 4);

-- UPDATE: change the price and stock of iPhone 15
UPDATE products SET price = 749.00, stock_qty = 20 WHERE product_name = 'iPhone 15';

-- DELETE: remove inactive products
DELETE FROM products WHERE is_active = 0;

-- Final SELECT: remaining products
SELECT product_id, product_name, price, stock_qty FROM products ORDER BY product_id;

-- ============================================================
-- EXERCISE B: Advanced Queries
-- ============================================================

-- ORDER BY ... DESC: most expensive first
SELECT product_name, price FROM products ORDER BY price DESC;

-- LIMIT: the 5 cheapest products
SELECT product_name, price FROM products ORDER BY price ASC LIMIT 5;

-- LIMIT with OFFSET: "page 2" with 3 products per page
SELECT product_name, price FROM products ORDER BY product_id LIMIT 3 OFFSET 3;

-- LIKE: partial name search
SELECT product_name FROM products WHERE product_name LIKE '%phone%';

-- COUNT with GROUP BY: number of products per category
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name;

-- AVG, MIN, MAX: price statistics
SELECT
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price)           AS min_price,
    MAX(price)           AS max_price
FROM products;

-- SUM(price * stock_qty): total inventory value
SELECT SUM(price * stock_qty) AS total_inventory_value FROM products;

-- HAVING: categories that contain at least 3 products
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
JOIN products p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(p.product_id) >= 3;

-- ============================================================
-- EXERCISE C: Reporting (bonus)
-- ============================================================

-- Report 1: total inventory value (rounded)
SELECT ROUND(SUM(price * stock_qty), 2) AS inventory_value FROM products;

-- Report 2: stock status label with CASE
SELECT
    product_name,
    stock_qty,
    CASE
        WHEN stock_qty = 0  THEN 'Out of stock'
        WHEN stock_qty < 20 THEN 'Low stock'
        WHEN stock_qty < 50 THEN 'Medium stock'
        ELSE 'High stock'
    END AS stock_status
FROM products
ORDER BY stock_qty;

-- Report 3: rank products by price inside each category
-- (window function, needs MySQL 8.0+ or MariaDB 10.2+)
SELECT
    c.category_name,
    p.product_name,
    p.price,
    ROW_NUMBER() OVER (PARTITION BY p.category_id ORDER BY p.price DESC) AS price_rank
FROM products p
JOIN categories c ON c.category_id = p.category_id
ORDER BY c.category_name, price_rank;

-- Report 4: group products into price ranges with CASE
SELECT
    CASE
        WHEN price < 50   THEN 'Budget (under 50)'
        WHEN price < 500  THEN 'Mid-range (50 to 499)'
        ELSE 'Premium (500 and above)'
    END AS price_range,
    COUNT(*) AS product_count
FROM products
GROUP BY price_range
ORDER BY MIN(price);

-- Report 5: dashboard view with several aggregates in one row
SELECT
    COUNT(*)                          AS total_products,
    SUM(stock_qty)                    AS total_units,
    ROUND(AVG(price), 2)              AS avg_price,
    ROUND(SUM(price * stock_qty), 2)  AS inventory_value
FROM products;

-- Report 6: top 3 products by stock value (calculated column)
SELECT product_name, price * stock_qty AS stock_value
FROM products
ORDER BY stock_value DESC
LIMIT 3;