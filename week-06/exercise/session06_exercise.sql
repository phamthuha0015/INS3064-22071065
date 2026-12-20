/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 06 - Exercise 06 (Exercises A, B, C)
 * Date: 2026-12-19
 */

-- ============================================================
-- EXERCISE A: Blog Database Design (blog_db)
-- ============================================================
DROP DATABASE IF EXISTS blog_db;
CREATE DATABASE blog_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE blog_db;

CREATE TABLE blog_users (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    username       VARCHAR(50)  NOT NULL UNIQUE,
    email          VARCHAR(100) NOT NULL UNIQUE,
    password_hash  VARCHAR(255) NOT NULL,
    created_at     DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categories (
    id    INT AUTO_INCREMENT PRIMARY KEY,
    name  VARCHAR(50) NOT NULL UNIQUE,
    slug  VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- A user writes many posts (1:N), a category contains many posts (1:N)
CREATE TABLE posts (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT NOT NULL,
    category_id   INT NULL,
    title         VARCHAR(200) NOT NULL,
    slug          VARCHAR(220) NOT NULL UNIQUE,
    body          TEXT NOT NULL,
    status        ENUM('draft','published') NOT NULL DEFAULT 'draft',
    published_at  DATETIME NULL,
    created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- deleting a user deletes the user's posts
    FOREIGN KEY (user_id) REFERENCES blog_users(id) ON DELETE CASCADE ON UPDATE CASCADE,
    -- deleting a category keeps the posts but clears the category
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- A post has many comments (1:N), a user writes many comments (1:N)
CREATE TABLE comments (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    post_id     INT NOT NULL,
    user_id     INT NOT NULL,
    body        TEXT NOT NULL,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id)      ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (user_id) REFERENCES blog_users(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE tags (
    id    INT AUTO_INCREMENT PRIMARY KEY,
    name  VARCHAR(50) NOT NULL UNIQUE,
    slug  VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Junction table for the many-to-many relationship posts <-> tags
CREATE TABLE post_tags (
    post_id  INT NOT NULL,
    tag_id   INT NOT NULL,
    PRIMARY KEY (post_id, tag_id),                          -- composite primary key
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (tag_id)  REFERENCES tags(id)  ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Small sample data
INSERT INTO blog_users (username, email, password_hash) VALUES
('ha_pham',  'ha@example.com',  '$2y$10$samplehashsamplehashsamplehashsamplehashsamplehash01'),
('an_nguyen','an@example.com',  '$2y$10$samplehashsamplehashsamplehashsamplehashsamplehash02');
INSERT INTO categories (name, slug) VALUES ('Tech', 'tech'), ('Travel', 'travel');
INSERT INTO tags (name, slug) VALUES ('PHP', 'php'), ('MySQL', 'mysql'), ('Design', 'design');
INSERT INTO posts (user_id, category_id, title, slug, body, status, published_at) VALUES
(1, 1, 'Getting started with PHP', 'getting-started-with-php', 'PHP is a server-side language.', 'published', NOW()),
(1, 1, 'MySQL basics',             'mysql-basics',             'Tables, keys and queries.',        'draft', NULL),
(2, 2, 'A trip to Da Nang',        'a-trip-to-da-nang',        'Beaches and great food.',          'published', NOW());
INSERT INTO comments (post_id, user_id, body) VALUES
(1, 2, 'Nice introduction!'),
(3, 1, 'I want to go there too.');
INSERT INTO post_tags (post_id, tag_id) VALUES (1,1),(2,2),(2,1),(3,3);

-- ============================================================
-- EXERCISE B: E-commerce Database Design (ecommerce_db)
-- ============================================================
DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_db;

CREATE TABLE customers (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(20),
    address     VARCHAR(255),
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- parent_id is a self-referencing foreign key for sub-categories (NULL = top level)
CREATE TABLE categories (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    parent_id  INT NULL,
    FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE products (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    category_id     INT NOT NULL,
    name            VARCHAR(150) NOT NULL,
    description     TEXT,
    price           DECIMAL(10,2) NOT NULL CHECK (price > 0),    -- DECIMAL, not FLOAT
    stock_quantity  INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE orders (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT NOT NULL,
    status        ENUM('pending','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
    total_amount  DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    order_id    INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(10,2) NOT NULL,                       -- price at the time of purchase, not a foreign key
    FOREIGN KEY (order_id)   REFERENCES orders(id)   ON DELETE CASCADE  ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Indexes on frequently queried columns (email is already indexed by UNIQUE)
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_status   ON orders (status);
CREATE INDEX idx_items_order_product ON order_items (order_id, product_id);

-- ============================================================
-- EXERCISE C: Normalize This (normalize_db) - bonus
-- ============================================================
DROP DATABASE IF EXISTS normalize_db;
CREATE DATABASE normalize_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE normalize_db;

-- The given denormalized table
CREATE TABLE raw_student_courses (
    student_id        INT,
    student_name      VARCHAR(100),
    student_email     VARCHAR(100),
    course_code       VARCHAR(10),
    course_name       VARCHAR(100),
    instructor_name   VARCHAR(100),
    instructor_email  VARCHAR(100),
    grade             VARCHAR(3),
    semester          VARCHAR(20)
) ENGINE=InnoDB;

INSERT INTO raw_student_courses VALUES
(1, 'An Nguyen',  'an@vnu.edu.vn',   'CS101', 'Intro to CS',     'Dr. Tuan', 'tuan@vnu.edu.vn', 'A',  'Fall2024'),
(1, 'An Nguyen',  'an@vnu.edu.vn',   'MA201', 'Linear Algebra',  'Dr. Lan',  'lan@vnu.edu.vn',  'B+', 'Fall2024'),
(2, 'Binh Tran',  'binh@vnu.edu.vn', 'CS101', 'Intro to CS',     'Dr. Tuan', 'tuan@vnu.edu.vn', 'A-', 'Fall2024'),
(3, 'Chi Le',     'chi@vnu.edu.vn',  'CS101', 'Intro to CS',     'Dr. Tuan', 'tuan@vnu.edu.vn', 'B',  'Fall2024'),
(3, 'Chi Le',     'chi@vnu.edu.vn',  'PH100', 'Physics I',       'Dr. Hung', 'hung@vnu.edu.vn', 'A',  'Spr2025');

/*
 * Normalization analysis
 * 1NF: already satisfied, every cell holds a single value.
 * 2NF: the key is (student_id, course_code). student_name and student_email
 *      depend only on student_id, and course_name depends only on course_code
 *      (partial dependencies) -> move them to students and courses.
 * 3NF: instructor_email depends on instructor_name, which depends on the
 *      course (transitive dependency) -> move instructors to their own table.
 */
CREATE TABLE students (
    student_id     INT PRIMARY KEY,
    student_name   VARCHAR(100) NOT NULL,
    student_email  VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE instructors (
    instructor_id     INT AUTO_INCREMENT PRIMARY KEY,         -- surrogate key
    instructor_name   VARCHAR(100) NOT NULL,
    instructor_email  VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE courses (
    course_code    VARCHAR(10) PRIMARY KEY,
    course_name    VARCHAR(100) NOT NULL,
    instructor_id  INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
) ENGINE=InnoDB;

CREATE TABLE enrollments (
    student_id   INT NOT NULL,
    course_code  VARCHAR(10) NOT NULL,
    grade        VARCHAR(3),
    semester     VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, course_code),                    -- composite primary key
    FOREIGN KEY (student_id)  REFERENCES students(student_id),
    FOREIGN KEY (course_code) REFERENCES courses(course_code)
) ENGINE=InnoDB;

INSERT INTO students (student_id, student_name, student_email) VALUES
(1, 'An Nguyen', 'an@vnu.edu.vn'),
(2, 'Binh Tran', 'binh@vnu.edu.vn'),
(3, 'Chi Le',    'chi@vnu.edu.vn');

INSERT INTO instructors (instructor_name, instructor_email) VALUES
('Dr. Tuan', 'tuan@vnu.edu.vn'),
('Dr. Lan',  'lan@vnu.edu.vn'),
('Dr. Hung', 'hung@vnu.edu.vn');

INSERT INTO courses (course_code, course_name, instructor_id) VALUES
('CS101', 'Intro to CS',    1),
('MA201', 'Linear Algebra', 2),
('PH100', 'Physics I',      3);

INSERT INTO enrollments (student_id, course_code, grade, semester) VALUES
(1, 'CS101', 'A',  'Fall2024'),
(1, 'MA201', 'B+', 'Fall2024'),
(2, 'CS101', 'A-', 'Fall2024'),
(3, 'CS101', 'B',  'Fall2024'),
(3, 'PH100', 'A',  'Spr2025');

-- Verification: this JOIN rebuilds the 5 original rows
SELECT
    s.student_id, s.student_name, s.student_email,
    c.course_code, c.course_name,
    i.instructor_name, i.instructor_email,
    e.grade, e.semester
FROM enrollments e
JOIN students    s ON s.student_id    = e.student_id
JOIN courses     c ON c.course_code   = e.course_code
JOIN instructors i ON i.instructor_id = c.instructor_id
ORDER BY s.student_id, c.course_code;