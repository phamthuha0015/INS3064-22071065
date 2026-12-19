/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 04 - Homework 04 (University Course Registration Database)
 * Date: 2026-12-19
 */


DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE university_db;


DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS departments;


CREATE TABLE departments (
    id          INT AUTO_INCREMENT PRIMARY KEY,           -- surrogate primary key
    name        VARCHAR(100) NOT NULL UNIQUE,             -- department name must be unique
    code        VARCHAR(10)  NOT NULL UNIQUE,             -- short code, e.g. IS
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP        -- row creation time
) ENGINE=InnoDB;


CREATE TABLE semesters (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(30) NOT NULL UNIQUE,              -- e.g. Fall 2024
    start_date  DATE NOT NULL,
    end_date    DATE NOT NULL,
    CHECK (end_date > start_date)                         -- a semester must end after it starts
) ENGINE=InnoDB;


CREATE TABLE instructors (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    department_id  INT NOT NULL,                          -- FK to departments
    first_name     VARCHAR(50)  NOT NULL,
    last_name      VARCHAR(50)  NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,          -- unique login/contact email
    phone          VARCHAR(20),
    hire_date      DATE NOT NULL,
    -- Block deleting a department that still has instructors; cascade id changes
    CONSTRAINT fk_instructors_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE students (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    department_id  INT NOT NULL,                          -- FK: major department
    student_code   VARCHAR(10)  NOT NULL UNIQUE,          -- e.g. 22071065
    first_name     VARCHAR(50)  NOT NULL,
    last_name      VARCHAR(50)  NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,
    gender         ENUM('Male','Female','Other') NOT NULL DEFAULT 'Other',  -- fixed set of values
    birth_date     DATE,
    gpa            DECIMAL(3,2) DEFAULT 0.00,             -- e.g. 3.45 on a 4.0 scale
    CHECK (gpa BETWEEN 0.00 AND 4.00),                    -- GPA must be in range
    CONSTRAINT fk_students_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE courses (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    department_id  INT NOT NULL,                          -- FK: owning department
    instructor_id  INT NULL,                              -- FK: may become NULL if instructor leaves
    course_code    VARCHAR(10)  NOT NULL UNIQUE,          -- e.g. IS101
    title          VARCHAR(150) NOT NULL,
    description    TEXT,                                  -- long text
    credits        TINYINT NOT NULL DEFAULT 3,
    CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_courses_instructor FOREIGN KEY (instructor_id)
        REFERENCES instructors(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE enrollments (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    student_id   INT NOT NULL,                            -- FK to students
    course_id    INT NOT NULL,                            -- FK to courses
    semester_id  INT NOT NULL,                            -- FK to semesters
    enrolled_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    grade        DECIMAL(3,2) NULL,                       -- optional: NULL until graded
    grade_letter ENUM('A','B','C','D','F') NULL,          -- optional letter grade
    CHECK (grade IS NULL OR grade BETWEEN 0.00 AND 4.00),
    -- A student cannot enroll in the same course twice in the same semester
    UNIQUE KEY unique_enrollment (student_id, course_id, semester_id),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id)
        REFERENCES students(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id)
        REFERENCES courses(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enroll_semester FOREIGN KEY (semester_id)
        REFERENCES semesters(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO departments (name, code) VALUES
('Information Systems',       'IS'),
('Computer Science',          'CS'),
('Business Administration',   'BA'),
('Mathematics',               'MA'),
('English Language',          'EN');

INSERT INTO semesters (name, start_date, end_date) VALUES
('Fall 2024',   '2024-09-01', '2024-12-31'),
('Spring 2025', '2025-01-15', '2025-05-31'),
('Summer 2025', '2025-06-10', '2025-08-15'),
('Fall 2025',   '2025-09-01', '2025-12-31'),
('Spring 2026', '2026-01-15', '2026-05-31');

INSERT INTO instructors (department_id, first_name, last_name, email, phone, hire_date) VALUES
(1, 'Hieu',  'Ta',     'hieu.ta@vnu.edu.vn',     '0901000001', '2015-08-20'),
(1, 'Lan',   'Nguyen', 'lan.nguyen@vnu.edu.vn',  '0901000002', '2018-03-12'),
(2, 'Tuan',  'Tran',   'tuan.tran@vnu.edu.vn',   '0901000003', '2012-09-05'),
(3, 'Mai',   'Le',     'mai.le@vnu.edu.vn',      '0901000004', '2016-01-18'),
(4, 'Hung',  'Pham',   'hung.pham@vnu.edu.vn',   '0901000005', '2010-06-30'),
(5, 'Thao',  'Vu',     'thao.vu@vnu.edu.vn',     '0901000006', '2019-11-02');

INSERT INTO students (department_id, student_code, first_name, last_name, email, gender, birth_date, gpa) VALUES
(1, '22071001', 'An',    'Nguyen', 'an.nguyen@student.vnu.edu.vn',    'Male',   '2004-02-14', 3.50),
(1, '22071002', 'Binh',  'Tran',   'binh.tran@student.vnu.edu.vn',    'Male',   '2004-05-21', 2.80),
(2, '22071003', 'Chi',   'Le',     'chi.le@student.vnu.edu.vn',       'Female', '2003-11-03', 3.80),
(3, '22071004', 'Dung',  'Pham',   'dung.pham@student.vnu.edu.vn',    'Male',   '2004-08-09', 2.40),
(1, '22071065', 'Ha',    'Pham',   'ha.pham@student.vnu.edu.vn',      'Female', '2004-01-30', 3.60),
(4, '22071006', 'Giang', 'Vo',     'giang.vo@student.vnu.edu.vn',     'Female', '2003-12-12', 3.20),
(5, '22071007', 'Khoa',  'Dang',   'khoa.dang@student.vnu.edu.vn',    'Male',   '2004-04-25', 3.00),
(2, '22071008', 'Linh',  'Hoang',  'linh.hoang@student.vnu.edu.vn',   'Female', '2004-07-17', 3.90);

INSERT INTO courses (department_id, instructor_id, course_code, title, description, credits) VALUES
(1, 1, 'IS101',  'Introduction to Information Systems', 'Basic concepts of information systems in business.', 3),
(1, 2, 'INS3064','Multimedia Design and Web Development', 'PHP, MySQL and web application development.', 3),
(2, 3, 'CS101',  'Programming Fundamentals',            'Variables, control flow, functions and arrays.', 4),
(2, 3, 'CS201',  'Data Structures',                     'Lists, stacks, queues, trees and graphs.', 4),
(3, 4, 'BA101',  'Principles of Management',            'Introduction to management theory and practice.', 3),
(4, 5, 'MA101',  'Calculus I',                          'Limits, derivatives and integrals.', 4),
(5, 6, 'EN101',  'Academic English',                    'Reading and writing skills for university study.', 2),
(1, 1, 'IS201',  'Database Systems',