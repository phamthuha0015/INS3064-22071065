/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 07 - Exercise 07 (Exercises A, B, C)
 * Date: 2026-12-19
 */


DROP DATABASE IF EXISTS shop_week7;
CREATE DATABASE shop_week7 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop_week7;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    slug VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending','shipped','delivered','cancelled') DEFAULT 'pending',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

INSERT INTO customers (full_name, email, city) VALUES
('An Nguyen',   'an@gmail.com',    'Hanoi'),
('Binh Tran',   'binh@gmail.com',  'Hanoi'),
('Chi Le',      'chi@gmail.com',   'HCMC'),
('Dung Pham',   'dung@gmail.com',  'Da Nang'),
('Emi Hoang',   'emi@gmail.com',   'HCMC'),
('Giang Vo',    'giang@gmail.com', 'Hue');

INSERT INTO categories (name, slug) VALUES
('Electronics', 'electronics'),
('Clothing',    'clothing'),
('Books',       'books'),
('Sports',      'sports'),
('Toys',        'toys');

INSERT INTO products (category_id, name, price, stock) VALUES
(1, 'Laptop',         1200.00, 15),
(1, 'Smartphone',      800.00, 30),
(1, 'Headphones',       50.00, 100),
(2, 'T-Shirt',          15.00, 200),
(2, 'Jeans',            40.00, 80),
(2, 'Jacket',           85.00, 40),
(3, 'PHP Programming',  35.00, 50),
(3, 'MySQL Cookbook',   45.00, 30),
(4, 'Football',         25.00, 60),
(4, 'Tennis Racket',    95.00, 20);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-09-15', 'delivered'),
(1, '2024-10-01', 'delivered'),
(2, '2024-09-20', 'shipped'),
(2, '2024-11-05', 'delivered'),
(3, '2024-10-10', 'delivered'),
(3, '2024-10-25', 'pending'),
(4, '2024-11-01', 'cancelled'),
(5, '2024-11-10', 'delivered'),
(5, '2024-11-15', 'shipped'),
(5, '2024-12-01', 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1, 1, 1200.00),
(1,  3, 2,   50.00),
(2,  2, 1,  800.00),
(2,  7, 1,   35.00),
(3,  4, 3,   15.00),
(3,  8, 1,   45.00),
(4,  9, 2,   25.00),
(5,  1, 1, 1200.00),
(5,  5, 2,   40.00),
(6,  6, 1,   85.00),
(7,  9, 1,   25.00),
(8,  2, 1,  800.00),
(8, 10, 1,   95.00),
(9,  7, 2,   35.00),
(10, 3, 1,   50.00),
(10, 4, 5,   15.00);

-- ============================================================
-- EXERCISE A: JOIN queries
-- ============================================================

-- A1: INNER JOIN, orders with customer info (returns 10 rows)
SELECT o.id AS order_id, o.order_date, o.status, c.full_name, c.city
FROM orders o
INNER JOIN customers c ON c.id = o.customer_id
ORDER BY o.id;

-- A2: LEFT JOIN, all products with category name (even without a category)
SELECT p.name AS product_name, p.price, c.name AS category_name
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
ORDER BY p.id;

-- A3: LEFT JOIN + IS NULL, categories with no products (returns Toys)
SELECT c.id AS category_id, c.name AS category_name
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
WHERE p.id IS NULL;

-- A4: order line items with product, category, quantity and line total
SELECT oi.order_id, p.name AS product_name, c.name AS category_name,
       oi.quantity, oi.unit_price, oi.quantity * oi.unit_price AS line_total
FROM order_items oi
JOIN products p        ON p.id = oi.product_id
LEFT JOIN categories c ON c.id = p.category_id
ORDER BY oi.order_id, oi.id;

-- A5: LEFT JOIN + GROUP BY, orders per customer (Giang Vo has 0)
SELECT c.full_name, COUNT(o.id) AS order_count
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.full_name
ORDER BY c.id;

-- A6: products never ordered (with the sample data every product was ordered, so 0 rows is correct)
SELECT p.id AS product_id, p.name AS product_name, p.price
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.id
WHERE oi.id IS NULL;

-- ============================================================
-- EXERCISE B: Reports with aggregate functions
-- (cancelled orders are excluded from revenue, because that money was not earned)
-- ============================================================

-- B1: revenue by category
SELECT c.name AS category_name, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN orders o     ON o.id = oi.order_id
JOIN products p   ON p.id = oi.product_id
JOIN categories c ON c.id = p.category_id
WHERE o.status <> 'cancelled'
GROUP BY c.id, c.name
ORDER BY total_revenue DESC;

-- B2: top 5 customers by total spending
SELECT c.full_name,
       SUM(oi.quantity * oi.unit_price) AS total_spent,
       COUNT(DISTINCT o.id)             AS order_count
FROM customers c
JOIN orders o       ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
WHERE o.status <> 'cancelled'
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC
LIMIT 5;

-- B3: average order value per customer (derived table computes each order total first)
SELECT c.full_name, COUNT(t.order_id) AS num_orders, ROUND(AVG(t.order_total), 2) AS avg_order_value
FROM customers c
JOIN (
    SELECT o.id AS order_id, o.customer_id, SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.id
    WHERE o.status <> 'cancelled'
    GROUP BY o.id, o.customer_id
) t ON t.customer_id = c.id
GROUP BY c.id, c.full_name
ORDER BY avg_order_value DESC;

-- B4: monthly revenue
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(oi.quantity * oi.unit_price)   AS monthly_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
WHERE o.status <> 'cancelled'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- B5: categories whose average product price is above 50 (HAVING filters groups)
SELECT c.name AS category_name, ROUND(AVG(p.price), 2) AS avg_price, COUNT(p.id) AS product_count
FROM categories c
JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
HAVING AVG(p.price) > 50;

-- ============================================================
-- EXERCISE C: Complex queries (bonus)
-- ============================================================

-- C1: month-over-month revenue growth with LAG() (MySQL 8.0+)
WITH monthly AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
           SUM(oi.quantity * oi.unit_price)   AS monthly_revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.id
    WHERE o.status <> 'cancelled'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month,
       monthly_revenue,
       LAG(monthly_revenue) OVER (ORDER BY month) AS prev_month_revenue,
       ROUND((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month))
             / LAG(monthly_revenue) OVER (ORDER BY month) * 100, 1) AS growth_pct
FROM monthly
ORDER BY month;

-- C2: customers who bought from ALL categories (double NOT EXISTS).
-- Cancelled orders are not counted. Toys has no products, so nobody can match: 0 rows is correct.
SELECT c.id AS customer_id, c.full_name
FROM customers c
WHERE NOT EXISTS (
    SELECT cat.id
    FROM categories cat
    WHERE NOT EXISTS (
        SELECT 1
        FROM orders o
        JOIN order_items oi ON oi.order_id = o.id
        JOIN products p     ON p.id = oi.product_id
        WHERE o.customer_id = c.id
          AND o.status <> 'cancelled'
          AND p.category_id = cat.id
    )
);