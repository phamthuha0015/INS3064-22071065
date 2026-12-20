/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 06 - Homework 06 (Online Bookstore Database)
 * Date: 2026-12-19
 */

/*
 * HOW THIS DESIGN REACHES THIRD NORMAL FORM (3NF)
 * 1NF: All columns are atomic. Many authors / categories per book are stored
 *      as rows in the junction tables book_authors and book_categories,
 *      not as a comma separated list in one column.
 * 2NF: Every non-key column depends on the whole primary key. Junction tables
 *      contain only their composite key. All other tables use a single
 *      surrogate key (id), so partial dependencies cannot happen.
 * 3NF: No non-key column depends on another non-key column. Publisher data
 *      lives in publishers (books keeps only publisher_id), customer data
 *      lives in customers, and parent categories use parent_id.
 * Note: order_items.unit_price and orders.total_amount are intentional
 *      snapshots of the price at purchase time, so history does not change
 *      when books.price changes later.
 */

DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bookstore_db;

-- ============================================================
-- Tables
-- ============================================================

-- authors: people who write books
CREATE TABLE authors (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    biography    TEXT,
    nationality  VARCHAR(50),
    birth_year   SMALLINT,
    CHECK (birth_year IS NULL OR birth_year > 1000)
) ENGINE=InnoDB;

-- publishers: companies that publish books
CREATE TABLE publishers (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    name     VARCHAR(100) NOT NULL UNIQUE,
    address  VARCHAR(255),
    website  VARCHAR(150)
) ENGINE=InnoDB;

-- categories: genres, with an optional parent category for sub-genres
CREATE TABLE categories (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(50) NOT NULL UNIQUE,
    description  TEXT,
    parent_id    INT NULL,                                  -- NULL = top level category
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_id)
        REFERENCES categories(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- books: the catalog; each book has exactly one publisher (1:N)
CREATE TABLE books (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    publisher_id      INT NOT NULL,
    title             VARCHAR(200) NOT NULL,
    isbn              VARCHAR(20)  NOT NULL UNIQUE,
    price             DECIMAL(10,2) NOT NULL,
    stock             INT NOT NULL DEFAULT 0,
    publication_date  DATE,
    CHECK (price > 0),
    CHECK (stock >= 0),
    CONSTRAINT fk_books_publisher FOREIGN KEY (publisher_id)
        REFERENCES publishers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- book_authors: junction table for the M:N relationship books <-> authors
CREATE TABLE book_authors (
    book_id    INT NOT NULL,
    author_id  INT NOT NULL,
    PRIMARY KEY (book_id, author_id),                       -- composite key prevents duplicates
    CONSTRAINT fk_ba_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ba_author FOREIGN KEY (author_id)
        REFERENCES authors(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- book_categories: junction table for the M:N relationship books <-> categories
CREATE TABLE book_categories (
    book_id      INT NOT NULL,
    category_id  INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    CONSTRAINT fk_bc_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_bc_category FOREIGN KEY (category_id)
        REFERENCES categories(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- customers: user accounts (password is stored as a hash)
CREATE TABLE customers (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,
    password_hash  VARCHAR(255) NOT NULL,
    phone          VARCHAR(20),
    address        VARCHAR(255),
    created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- orders: order header, one customer has many orders (1:N)
CREATE TABLE orders (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    customer_id       INT NOT NULL,
    order_date        DATE NOT NULL,
    status            ENUM('pending','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
    shipping_address  VARCHAR(255) NOT NULL,
    total_amount      DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CHECK (total_amount >= 0),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- order_items: line items; resolves the M:N relationship orders <-> books
CREATE TABLE order_items (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    order_id    INT NOT NULL,
    book_id     INT NOT NULL,
    quantity    INT NOT NULL DEFAULT 1,
    unit_price  DECIMAL(10,2) NOT NULL,                     -- price at purchase time (snapshot)
    subtotal    DECIMAL(10,2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    CHECK (quantity > 0),
    CHECK (unit_price > 0),
    CONSTRAINT fk_oi_order FOREIGN KEY (order_id)
        REFERENCES orders(id) ON DELETE CASCADE ON UPDATE CASCADE,   -- deleting an order deletes its items
    CONSTRAINT fk_oi_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- reviews: a customer reviews a book (1:N from both sides)
CREATE TABLE reviews (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    customer_id  INT NOT NULL,
    book_id      INT NOT NULL,
    rating       TINYINT NOT NULL,
    comment      TEXT,
    review_date  DATE NOT NULL,
    CHECK (rating BETWEEN 1 AND 5),
    UNIQUE KEY unique_review (customer_id, book_id),        -- one review per customer per book
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id)
        REFERENCES customers(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_reviews_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- Sample data
-- ============================================================
INSERT INTO authors (name, biography, nationality, birth_year) VALUES
('Nguyen Nhat Anh',   'Vietnamese novelist famous for stories about childhood.', 'Vietnam', 1955),
('Haruki Murakami',   'Japanese writer of novels and short stories.',            'Japan',   1949),
('J.K. Rowling',      'British author of the Harry Potter series.',              'UK',      1965),
('Yuval Noah Harari', 'Historian and author of books on human history.',         'Israel',  1976),
('Robert C. Martin',  'Software engineer and author known as Uncle Bob.',        'USA',     1952),
('Paulo Coelho',      'Brazilian novelist and lyricist.',                        'Brazil',  1947);

INSERT INTO publishers (name, address, website) VALUES
('Kim Dong Publishing House', '55 Quang Trung, Hanoi, Vietnam',      'https://nxbkimdong.com.vn'),
('Penguin Random House',      '1745 Broadway, New York, USA',         'https://www.penguinrandomhouse.com'),
('Bloomsbury',                '50 Bedford Square, London, UK',        'https://www.bloomsbury.com'),
('Pearson',                   '80 Strand, London, UK',                'https://www.pearson.com');

INSERT INTO categories (name, description, parent_id) VALUES
('Fiction',     'Novels and stories',                  NULL),
('Non-fiction', 'Factual and educational books',       NULL),
('Technology',  'Computing and software engineering',  NULL),
('Fantasy',     'Fantasy fiction (sub-genre of Fiction)', 1),
('History',     'History books (sub-genre of Non-fiction)', 2);

INSERT INTO books (publisher_id, title, isbn, price, stock, publication_date) VALUES
(1, 'Cho toi xin mot ve di tuoi tho',            '9786041000011',  6.50, 120, '2008-12-01'),
(2, 'Norwegian Wood',                            '9780375704024', 14.99,  60, '2000-09-12'),
(3, 'Harry Potter and the Philosopher''s Stone', '9781408855652', 12.99,  90, '2014-09-01'),
(2, 'Sapiens: A Brief History of Humankind',     '9780062316097', 18.00,  70, '2015-02-10'),
(4, 'Clean Code',                                '9780132350884', 42.50,  35, '2008-08-01'),
(2, 'The Alchemist',                             '9780061122415', 10.99,  80, '2006-04-25'),
(2, 'Homo Deus',                                 '9780062464316', 19.50,  45, '2017-02-21'),
(4, 'Clean Architecture',                        '9780134494166', 38.00,  25, '2017-09-12');

INSERT INTO book_authors (book_id, author_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,4),(8,5);

INSERT INTO book_categories (book_id, category_id) VALUES
(1,1),(2,1),(3,1),(3,4),(4,2),(4,5),(5,3),(6,1),(7,2),(7,3),(8,3);

INSERT INTO customers (full_name, email, password_hash, phone, address) VALUES
('An Nguyen',  'an.nguyen@example.com',  '$2y$10$abcdefghijklmnopqrstuuAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', '0901111001', '12 Tran Duy Hung, Hanoi'),
('Binh Tran',  'binh.tran@example.com',  '$2y$10$abcdefghijklmnopqrstuuBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB', '0901111002', '45 Nguyen Trai, Hanoi'),
('Chi Le',     'chi.le@example.com',     '$2y$10$abcdefghijklmnopqrstuuCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC', '0901111003', '8 Le Loi, Da Nang'),
('Dung Pham',  'dung.pham@example.com',  '$2y$10$abcdefghijklmnopqrstuuDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD', '0901111004', '99 Hai Ba Trung, Ho Chi Minh City'),
('Ha Pham',    'ha.pham@example.com',    '$2y$10$abcdefghijklmnopqrstuuEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE', '0901111005', '3 Cau Giay, Hanoi');

INSERT INTO orders (customer_id, order_date, status, shipping_address, total_amount) VALUES
(1, '2026-01-10', 'delivered', '12 Tran Duy Hung, Hanoi',            55.50),
(1, '2026-02-14', 'delivered', '12 Tran Duy Hung, Hanoi',            23.98),
(2, '2026-02-20', 'shipped',   '45 Nguyen Trai, Hanoi',              37.50),
(3, '2026-03-05', 'delivered', '8 Le Loi, Da Nang',                  43.47),
(4, '2026-03-18', 'pending',   '99 Hai Ba Trung, Ho Chi Minh City',  80.50),
(2, '2026-04-02', 'cancelled', '45 Nguyen Trai, Hanoi',              32.49);

-- subtotal is generated automatically, so it is not inserted
INSERT INTO order_items (order_id, book_id, quantity, unit_price) VALUES
(1, 1, 2,  6.50),
(1, 5, 1, 42.50),
(2, 3, 1, 12.99),
(2, 6, 1, 10.99),
(3, 4, 1, 18.00),
(3, 7, 1, 19.50),
(4, 2, 1, 14.99),
(4, 6, 2, 10.99),
(4, 1, 1,  6.50),
(5, 8, 1, 38.00),
(5, 5, 1, 42.50),
(6, 1, 3,  6.50),
(6, 3, 1, 12.99);

INSERT INTO reviews (customer_id, book_id, rating, comment, review_date) VALUES
(1, 1, 5, 'A warm and funny childhood story.',          '2026-01-20'),
(1, 5, 4, 'Very useful for writing cleaner code.',      '2026-01-25'),
(1, 3, 5, 'Magical from the first page.',               '2026-02-28'),
(2, 4, 5, 'A fascinating look at human history.',       '2026-03-05'),
(2, 7, 3, 'Interesting ideas but a bit long.',          '2026-03-10'),
(3, 2, 4, 'Beautiful and melancholic.',                 '2026-03-20'),
(3, 6, 5, 'Short, simple and inspiring.',               '2026-03-22'),
(4, 8, 4, 'Great overview of software architecture.',   '2026-04-01'),
(5, 3, 5, 'My favorite fantasy book.',                  '2026-04-05'),
(5, 1, 4, 'Nostalgic and easy to read.',                '2026-04-06');