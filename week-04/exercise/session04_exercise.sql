/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 04 - Exercise 04 (Exercises A, B, C)
 * Date: 2026-12-19
 */

-- ============================================================
-- EXERCISE A: Student Database (student_management)
-- ============================================================
DROP DATABASE IF EXISTS student_management;
CREATE DATABASE student_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE student_management;

CREATE TABLE classes (
    class_id    INT AUTO_INCREMENT PRIMARY KEY,
    class_name  VARCHAR(50) NOT NULL,
    room        VARCHAR(20),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE students (
    student_id  INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,                
    gender      ENUM('Male','Female','Other') NOT NULL,      
    birth_date  DATE,
    class_id    INT NULL,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;


INSERT INTO classes (class_name, room) VALUES
('IS-K22A', 'A101'),
('IS-K22B', 'B202');

INSERT INTO students (full_name, email, gender, birth_date, class_id) VALUES
('Nguyen Van An',  'an@vnu.edu.vn',    'Male',   '2004-02-14', 1),
('Tran Thi Binh',  'binh@vnu.edu.vn',  'Female', '2004-05-21', 1),
('Le Van Chi',     'chi@vnu.edu.vn',   'Male',   '2003-11-03', 2),
('Pham Thi Dung',  'dung@vnu.edu.vn',  'Female', '2004-08-09', 2),
('Hoang Minh Em',  'em@vnu.edu.vn',    'Other',  '2004-04-25', 1);

DESCRIBE classes;
DESCRIBE students;

-- ============================================================
-- EXERCISE B: Product Database (shop_db)
-- ============================================================
DROP DATABASE IF EXISTS shop_db;
CREATE DATABASE shop_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop_db;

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
('Smartphones', 'Mobile phones and accessories'),
('Laptops',     'Notebook computers'),
('Audio',       'Headphones and speakers'),
('Accessories', 'Cables, cases and other items');

INSERT INTO products (product_name, description, price, stock_qty, is_active, category_id) VALUES
('iPhone 15',          'Apple smartphone 128GB',        799.00, 25, 1, 1),
('Samsung Galaxy S24', 'Android flagship phone',        749.00, 30, 1, 1),
('MacBook Pro 14',     'Apple laptop with M3 Pro chip', 1999.00, 10, 1, 2),
('Dell XPS 13',        'Ultra-thin Windows laptop',     1299.00, 12, 1, 2),
('AirPods Pro',        'Wireless noise cancelling earbuds', 249.00, 50, 1, 3),
('Sony WH-1000XM5',    'Over-ear wireless headphones',  399.00, 20, 1, 3),
('USB-C Cable',        '1 meter braided cable',          12.50, 200, 1, 4),
('Old Phone Case',     'Discontinued product',            5.00,  0, 0, 4);

DESCRIBE categories;
DESCRIBE products;

-- ============================================================
-- EXERCISE C: Library Database (library_db) - bonus
-- ============================================================
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE library_db;

CREATE TABLE books (
    book_id           INT AUTO_INCREMENT PRIMARY KEY,
    title             VARCHAR(150) NOT NULL,
    author            VARCHAR(100) NOT NULL,
    isbn              VARCHAR(20)  NOT NULL UNIQUE,
    total_copies      INT NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies  INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0),
    CHECK (available_copies <= total_copies)                 -- cannot have more available than total
) ENGINE=InnoDB;

CREATE TABLE members (
    member_id    INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    join_date    DATE NOT NULL,
    is_active    TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE borrowings (
    borrowing_id  INT AUTO_INCREMENT PRIMARY KEY,
    book_id       INT NOT NULL,
    member_id     INT NOT NULL,
    borrow_date   DATE NOT NULL,
    due_date      DATE NOT NULL,
    return_date   DATE NULL,                                 
    status        ENUM('borrowed','returned','overdue') NOT NULL DEFAULT 'borrowed',
    CHECK (due_date >= borrow_date),

    FOREIGN KEY (book_id)   REFERENCES books(book_id)     ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO books (title, author, isbn, total_copies, available_copies) VALUES
('PHP and MySQL Web Development', 'Luke Welling',  '9780321833877', 5, 4),
('Clean Code',                    'Robert Martin', '9780132350884', 3, 2),
('Database System Concepts',      'Abraham Silberschatz', '9780078022159', 4, 4),
('Learning SQL',                  'Alan Beaulieu', '9780596520830', 2, 1),
('The Pragmatic Programmer',      'Andrew Hunt',   '9780135957059', 3, 3);

INSERT INTO members (full_name, email, join_date) VALUES
('Nguyen Van An',  'an@vnu.edu.vn',   '2024-09-01'),
('Tran Thi Binh',  'binh@vnu.edu.vn', '2024-09-05'),
('Le Van Chi',     'chi@vnu.edu.vn',  '2024-10-10');

INSERT INTO borrowings (book_id, member_id, borrow_date, due_date, return_date, status) VALUES
(1, 1, '2024-10-01', '2024-10-15', '2024-10-14', 'returned'),
(2, 2, '2024-11-01', '2024-11-15', NULL,         'borrowed'),
(4, 3, '2024-09-20', '2024-10-04', NULL,         'overdue'),
(1, 2, '2024-11-05', '2024-11-19', NULL,         'borrowed'),
(3, 1, '2024-11-10', '2024-11-24', '2024-11-20', 'returned');

DESCRIBE books;
DESCRIBE members;
DESCRIBE borrowings;