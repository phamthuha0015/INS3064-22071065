/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 05 - Homework 05 (University Queries)
 * Date: 2026-12-19
 */

USE university_db;

/*
 * Query 1: List all semesters
 * Description: Basic SELECT that returns every column of the semesters table.
 * Expected Output: 5 rows, one per semester, with id, name and dates.
 */
SELECT * FROM semesters ORDER BY id;

/*
 * +----+-------------+------------+------------+
 * | id | name        | start_date | end_date   |
 * +----+-------------+------------+------------+
 * |  1 | Fall 2024   | 2024-09-01 | 2024-12-31 |
 * |  2 | Spring 2025 | 2025-01-15 | 2025-05-31 |
 * |  3 | Summer 2025 | 2025-06-10 | 2025-08-15 |
 * |  4 | Fall 2025   | 2025-09-01 | 2025-12-31 |
 * |  5 | Spring 2026 | 2026-01-15 | 2026-05-31 |
 * +----+-------------+------------+------------+
 * (5 rows)
 */

/*
 * Query 2: Students with GPA above 3.0
 * Description: Uses WHERE with a comparison operator to keep only strong students.
 * Expected Output: 5 students whose GPA is greater than 3.00.
 */
SELECT student_code, first_name, last_name, gpa
FROM students
WHERE gpa > 3.0
ORDER BY id;

/*
 * +--------------+------------+-----------+------+
 * | student_code | first_name | last_name | gpa  |
 * +--------------+------------+-----------+------+
 * | 22071001     | An         | Nguyen    | 3.50 |
 * | 22071003     | Chi        | Le        | 3.80 |
 * | 22071065     | Ha         | Pham      | 3.60 |
 * | 22071006     | Giang      | Vo        | 3.20 |
 * | 22071008     | Linh       | Hoang     | 3.90 |
 * +--------------+------------+-----------+------+
 * (5 rows)
 */

/*
 * Query 3: Information Systems courses with at least 3 credits
 * Description: Combines two conditions with AND (department 1 = Information Systems).
 * Expected Output: 3 courses of the IS department that have 3 or more credits.
 */
SELECT course_code, title, credits
FROM courses
WHERE department_id = 1 AND credits >= 3
ORDER BY course_code;

/*
 * +-------------+---------------------------------------+---------+
 * | course_code | title                                 | credits |
 * +-------------+---------------------------------------+---------+
 * | INS3064     | Multimedia Design and Web Development |       3 |
 * | IS101       | Introduction to Information Systems   |       3 |
 * | IS201       | Database Systems                      |       3 |
 * +-------------+---------------------------------------+---------+
 * (3 rows)
 */

/*
 * Query 4: Students ordered by last name
 * Description: Sorts students by last name A-Z, then by first name A-Z.
 * Expected Output: All 8 students in alphabetical order of last name.
 */
SELECT last_name, first_name, student_code
FROM students
ORDER BY last_name ASC, first_name ASC;

/*
 * +-----------+------------+--------------+
 * | last_name | first_name | student_code |
 * +-----------+------------+--------------+
 * | Dang      | Khoa       | 22071007     |
 * | Hoang     | Linh       | 22071008     |
 * | Le        | Chi        | 22071003     |
 * | Nguyen    | An         | 22071001     |
 * | Pham      | Dung       | 22071004     |
 * | Pham      | Ha         | 22071065     |
 * | Tran      | Binh       | 22071002     |
 * | Vo        | Giang      | 22071006     |
 * +-----------+------------+--------------+
 * (8 rows)
 */

/*
 * Query 5: Top 3 highest-graded enrollments
 * Description: Sorts graded enrollments by grade (highest first) and keeps only 3 rows.
 *              The second sort key (id) makes the result stable when grades are equal.
 * Expected Output: Two enrollments with grade 4.00 and one with 3.70.
 */
SELECT id AS enrollment_id, student_id, course_id, grade
FROM enrollments
WHERE grade IS NOT NULL
ORDER BY grade DESC, id ASC
LIMIT 3;

/*
 * +---------------+------------+-----------+-------+
 * | enrollment_id | student_id | course_id | grade |
 * +---------------+------------+-----------+-------+
 * |             5 |          3 |         3 |  4.00 |
 * |            13 |          8 |         3 |  4.00 |
 * |             1 |          1 |         2 |  3.70 |
 * +---------------+------------+-----------+-------+
 * (3 rows)
 */

/*
 * Query 6: Courses whose title contains "Data"
 * Description: Uses LIKE with % wildcards to search a pattern inside the title.
 * Expected Output: 2 courses (Data Structures and Database Systems).
 */
SELECT course_code, title
FROM courses
WHERE title LIKE '%Data%'
ORDER BY course_code;

/*
 * +-------------+------------------+
 * | course_code | title            |
 * +-------------+------------------+
 * | CS201       | Data Structures  |
 * | IS201       | Database Systems |
 * +-------------+------------------+
 * (2 rows)
 */

/*
 * Query 7: Course and credit totals
 * Description: Uses the aggregate functions COUNT, SUM and AVG on the courses table.
 * Expected Output: A single row: 8 courses, 26 credits in total, 3.25 credits on average.
 */
SELECT
    COUNT(*)                AS total_courses,
    SUM(credits)            AS total_credits,
    ROUND(AVG(credits), 2)  AS average_credits
FROM courses;

/*
 * +---------------+---------------+-----------------+
 * | total_courses | total_credits | average_credits |
 * +---------------+---------------+-----------------+
 * |             8 |            26 |            3.25 |
 * +---------------+---------------+-----------------+
 * (1 row)
 */

/*
 * Query 8: Departments with at least 2 courses
 * Description: Groups courses by department, counts them, and uses HAVING to
 *              keep only the groups with 2 or more courses.
 * Expected Output: Information Systems (3 courses) and Computer Science (2 courses).
 */
SELECT d.name AS department_name, COUNT(c.id) AS course_count
FROM departments d
JOIN courses c ON c.department_id = d.id
GROUP BY d.id, d.name
HAVING COUNT(c.id) >= 2
ORDER BY course_count DESC, department_name;

/*
 * +---------------------+--------------+
 * | department_name     | course_count |
 * +---------------------+--------------+
 * | Information Systems |            3 |
 * | Computer Science    |            2 |
 * +---------------------+--------------+
 * (2 rows)
 */

/*
 * Query 9: Courses with instructor names
 * Description: Joins the courses and instructors tables to show
 *              each course title alongside the instructor who teaches it.
 * Expected Output: 8 courses with the full name of their instructor.
 */
SELECT
    c.course_code,
    c.title        AS course_title,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.id
ORDER BY c.course_code;

/*
 * +-------------+---------------------------------------+-----------------+
 * | course_code | course_title                          | instructor_name |
 * +-------------+---------------------------------------+-----------------+
 * | BA101       | Principles of Management              | Mai Le          |
 * | CS101       | Programming Fundamentals              | Tuan Tran       |
 * | CS201       | Data Structures                       | Tuan Tran       |
 * | EN101       | Academic English                      | Thao Vu         |
 * | INS3064     | Multimedia Design and Web Development | Lan Nguyen      |
 * | IS101       | Introduction to Information Systems   | Hieu Ta         |
 * | IS201       | Database Systems                      | Hieu Ta         |
 * | MA101       | Calculus I                            | Hung Pham       |
 * +-------------+---------------------------------------+-----------------+
 * (8 rows)
 */

/*
 * Query 10: Enrollments with student, course, semester and grade
 * Description: Joins four tables (enrollments, students, courses, semesters)
 *              to build a readable enrollment report. Grade is NULL while in progress.
 * Expected Output: 14 rows, one per enrollment.
 */
SELECT
    e.id AS enrollment_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.title AS course_title,
    sem.name AS semester_name,
    e.grade
FROM enrollments e
JOIN students  s   ON e.student_id  = s.id
JOIN courses   c   ON e.course_id   = c.id
JOIN semesters sem ON e.semester_id = sem.id
ORDER BY e.id;

/*
 * +---------------+--------------+---------------------------------------+-------------+-------+
 * | enrollment_id | student_name | course_title                          | semester    | grade |
 * +---------------+--------------+---------------------------------------+-------------+-------+
 * |             1 | An Nguyen    | Multimedia Design and Web Development | Fall 2024   |  3.70 |
 * |             2 | An Nguyen    | Database Systems                      | Spring 2025 |  3.30 |
 * |             3 | Binh Tran    | Multimedia Design and Web Development | Fall 2024   |  2.70 |
 * |             4 | Binh Tran    | Programming Fundamentals              | Fall 2024   |  2.30 |
 * |             5 | Chi Le       | Programming Fundamentals              | Fall 2024   |  4.00 |
 * |             6 | Chi Le       | Data Structures                       | Spring 2025 |  3.70 |
 * |             7 | Dung Pham    | Principles of Management              | Fall 2024   |  2.00 |
 * |             8 | Ha Pham      | Multimedia Design and Web Development | Fall 2024   |  3.70 |
 * |             9 | Ha Pham      | Database Systems                      | Spring 2025 |  3.00 |
 * |            10 | Ha Pham      | Introduction to Information Systems   | Fall 2024   |  3.30 |
 * |            11 | Giang Vo     | Calculus I                            | Fall 2024   |  3.00 |
 * |            12 | Khoa Dang    | Academic English                      | Spring 2025 |  3.00 |
 * |            13 | Linh Hoang   | Programming Fundamentals              | Fall 2024   |  4.00 |
 * |            14 | Linh Hoang   | Data Structures                       | Spring 2025 |  NULL |
 * +---------------+--------------+---------------------------------------+-------------+-------+
 * (14 rows)
 * (The column header is shown as semester_name in the real output.)
 */