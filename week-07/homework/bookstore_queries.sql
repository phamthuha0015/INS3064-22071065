/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 07 - Homework 07 (Advanced SQL on the Bookstore database)
 * Date: 2026-12-19
 */

USE bookstore_db;

-- Query 1: JOIN. List every book with its author(s). A book with several authors appears once per author.
SELECT
    b.title   AS book_title,
    b.isbn,
    a.name    AS author_name
FROM books b
JOIN book_authors ba ON ba.book_id = b.id
JOIN authors a       ON a.id = ba.author_id
ORDER BY b.title, a.name;
/*
 * +---------------------------------------+---------------+-------------------+
 * | book_title                            | isbn          | author_name       |
 * +---------------------------------------+---------------+-------------------+
 * | Cho toi xin mot ve di tuoi tho        | 9786041000011 | Nguyen Nhat Anh   |
 * | Clean Architecture                    | 9780134494166 | Robert C. Martin  |
 * | Clean Code                            | 9780132350884 | Robert C. Martin  |
 * | Harry Potter and the Philosopher's... | 9781408855652 | J.K. Rowling      |
 * | Homo Deus                             | 9780062464316 | Yuval Noah Harari |
 * | Norwegian Wood                        | 9780375704024 | Haruki Murakami   |
 * | Sapiens: A Brief History of Humankind | 9780062316097 | Yuval Noah Harari |
 * | The Alchemist                         | 9780061122415 | Paulo Coelho      |
 * +---------------------------------------+---------------+-------------------+
 * (8 rows)
 */

-- Query 2: JOIN. All order lines with customer name, order date, book title, quantity and line total, newest orders first.
SELECT
    c.full_name  AS customer_name,
    o.order_date,
    b.title      AS book_title,
    oi.quantity,
    oi.quantity * oi.unit_price AS line_total
FROM orders o
JOIN customers c    ON c.id = o.customer_id
JOIN order_items oi ON oi.order_id = o.id
JOIN books b        ON b.id = oi.book_id
ORDER BY o.order_date DESC, o.id, oi.id;
/*
 * +---------------+------------+--------------------------------+----------+------------+
 * | customer_name | order_date | book_title                     | quantity | line_total |
 * +---------------+------------+--------------------------------+----------+------------+
 * | Binh Tran     | 2026-04-02 | Cho toi xin mot ve di tuoi tho |        3 |      19.50 |
 * | Binh Tran     | 2026-04-02 | Harry Potter and the ...       |        1 |      12.99 |
 * | Dung Pham     | 2026-03-18 | Clean Architecture             |        1 |      38.00 |
 * | Dung Pham     | 2026-03-18 | Clean Code                     |        1 |      42.50 |
 * | Chi Le        | 2026-03-05 | Norwegian Wood                 |        1 |      14.99 |
 * | Chi Le        | 2026-03-05 | The Alchemist                  |        2 |      21.98 |
 * | Chi Le        | 2026-03-05 | Cho toi xin mot ve di tuoi tho |        1 |       6.50 |
 * | Binh Tran     | 2026-02-20 | Sapiens: A Brief History ...   |        1 |      18.00 |
 * | Binh Tran     | 2026-02-20 | Homo Deus                      |        1 |      19.50 |
 * | An Nguyen     | 2026-02-14 | Harry Potter and the ...       |        1 |      12.99 |
 * | An Nguyen     | 2026-02-14 | The Alchemist                  |        1 |      10.99 |
 * | An Nguyen     | 2026-01-10 | Cho toi xin mot ve di tuoi tho |        2 |      13.00 |
 * | An Nguyen     | 2026-01-10 | Clean Code                     |        1 |      42.50 |
 * +---------------+------------+--------------------------------+----------+------------+
 * (13 rows; long titles are shortened here)
 */

-- Query 3: JOIN across 4 tables. Each book with its publisher and all its categories in one cell.
SELECT
    b.title AS book_title,
    p.name  AS publisher_name,
    GROUP_CONCAT(c.name ORDER BY c.name SEPARATOR ', ') AS categories
FROM books b
JOIN publishers p       ON p.id = b.publisher_id
JOIN book_categories bc ON bc.book_id = b.id
JOIN categories c       ON c.id = bc.category_id
GROUP BY b.id, b.title, p.name
ORDER BY b.title;
/*
 * +--------------------------------+----------------------+--------------------+
 * | book_title                     | publisher_name       | categories         |
 * +--------------------------------+----------------------+--------------------+
 * | Cho toi xin mot ve di tuoi tho | Kim Dong Publishing  | Fiction            |
 * | Clean Architecture             | Pearson              | Technology         |
 * | Clean Code                     | Pearson              | Technology         |
 * | Harry Potter and the ...       | Bloomsbury           | Fantasy, Fiction   |
 * | Homo Deus                      | Penguin Random House | Non-fiction, Tech. |
 * | Norwegian Wood                 | Penguin Random House | Fiction            |
 * | Sapiens: A Brief History ...   | Penguin Random House | History, Non-fic.  |
 * | The Alchemist                  | Penguin Random House | Fiction            |
 * +--------------------------------+----------------------+--------------------+
 * (8 rows; some text is shortened here)
 */

-- Query 4: GROUP BY. Total quantity sold and total revenue for each book, highest revenue first.
SELECT
    b.title AS book_title,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM books b
JOIN order_items oi ON oi.book_id = b.id
GROUP BY b.id, b.title
ORDER BY total_revenue DESC;
/*
 * +--------------------------------+----------------+---------------+
 * | book_title                     | total_quantity | total_revenue |
 * +--------------------------------+----------------+---------------+
 * | Clean Code                     |              2 |         85.00 |
 * | Cho toi xin mot ve di tuoi tho |              6 |         39.00 |
 * | Clean Architecture             |              1 |         38.00 |
 * | The Alchemist                  |              3 |         32.97 |
 * | Harry Potter and the ...       |              2 |         25.98 |
 * | Homo Deus                      |              1 |         19.50 |
 * | Sapiens: A Brief History ...   |              1 |         18.00 |
 * | Norwegian Wood                 |              1 |         14.99 |
 * +--------------------------------+----------------+---------------+
 * (8 rows; all order statuses are counted)
 */

-- Query 5: GROUP BY + LEFT JOIN. Orders count and total spent per customer, including customers with no orders.
SELECT
    c.full_name AS customer_name,
    COUNT(o.id) AS order_count,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC;
/*
 * +---------------+-------------+-------------+
 * | customer_name | order_count | total_spent |
 * +---------------+-------------+-------------+
 * | Dung Pham     |           1 |       80.50 |
 * | An Nguyen     |           2 |       79.48 |
 * | Binh Tran     |           2 |       69.99 |
 * | Chi Le        |           1 |       43.47 |
 * | Ha Pham       |           0 |        0.00 |
 * +---------------+-------------+-------------+
 * (5 rows)
 */

-- Query 6: Subquery in WHERE. Books priced above the average book price (average = 20.43375).
SELECT title AS book_title, price
FROM books
WHERE price > (SELECT AVG(price) FROM books)
ORDER BY price DESC;
/*
 * +--------------------+-------+
 * | book_title         | price |
 * +--------------------+-------+
 * | Clean Code         | 42.50 |
 * | Clean Architecture | 38.00 |
 * +--------------------+-------+
 * (2 rows)
 */

-- Query 7: Subquery in HAVING. The author(s) whose books sold the most copies. Uses MAX() instead of LIMIT, so ties are kept.
SELECT
    a.name AS author_name,
    SUM(oi.quantity) AS total_quantity
FROM authors a
JOIN book_authors ba ON ba.author_id = a.id
JOIN order_items oi  ON oi.book_id = ba.book_id
GROUP BY a.id, a.name
HAVING SUM(oi.quantity) = (
    SELECT MAX(t.author_qty)
    FROM (
        SELECT SUM(oi2.quantity) AS author_qty
        FROM book_authors ba2
        JOIN order_items oi2 ON oi2.book_id = ba2.book_id
        GROUP BY ba2.author_id
    ) AS t
);
/*
 * +-----------------+----------------+
 * | author_name     | total_quantity |
 * +-----------------+----------------+
 * | Nguyen Nhat Anh |              6 |
 * +-----------------+----------------+
 * (1 row)
 */

-- Query 8: HAVING. Customers who wrote more than 2 reviews with a rating of 3 or higher.
SELECT
    c.full_name AS customer_name,
    COUNT(r.id) AS review_count
FROM customers c
JOIN reviews r ON r.customer_id = c.id
WHERE r.rating >= 3
GROUP BY c.id, c.full_name
HAVING COUNT(r.id) > 2;
/*
 * +---------------+--------------+
 * | customer_name | review_count |
 * +---------------+--------------+
 * | An Nguyen     |            3 |
 * +---------------+--------------+
 * (1 row)
 */

-- Query 9: VIEW. Create v_book_sales_summary (sales and reviews per book), then select from it.
-- Sales and reviews are summed in separate subqueries so the joins do not multiply rows.
DROP VIEW IF EXISTS v_book_sales_summary;

CREATE VIEW v_book_sales_summary AS
SELECT
    b.title AS book_title,
    b.isbn,
    p.name  AS publisher_name,
    COALESCE(s.total_quantity, 0) AS total_quantity_sold,
    COALESCE(s.total_revenue, 0)  AS total_revenue,
    r.avg_rating,
    COALESCE(r.review_count, 0)   AS review_count
FROM books b
JOIN publishers p ON p.id = b.publisher_id
LEFT JOIN (
    SELECT book_id, SUM(quantity) AS total_quantity, SUM(subtotal) AS total_revenue
    FROM order_items
    GROUP BY book_id
) s ON s.book_id = b.id
LEFT JOIN (
    SELECT book_id, ROUND(AVG(rating), 2) AS avg_rating, COUNT(*) AS review_count
    FROM reviews
    GROUP BY book_id
) r ON r.book_id = b.id;

SELECT book_title, isbn, publisher_name, total_quantity_sold, total_revenue, avg_rating, review_count
FROM v_book_sales_summary
ORDER BY total_revenue DESC;
/*
 * +--------------------------------+---------------+------------+------+--------+--------+---------+
 * | book_title                     | isbn          | publisher  | qty  | revenue| rating | reviews |
 * +--------------------------------+---------------+------------+------+--------+--------+---------+
 * | Clean Code                     | 9780132350884 | Pearson    |    2 |  85.00 |   4.00 |       1 |
 * | Cho toi xin mot ve di tuoi tho | 9786041000011 | Kim Dong   |    6 |  39.00 |   4.50 |       2 |
 * | Clean Architecture             | 9780134494166 | Pearson    |    1 |  38.00 |   4.00 |       1 |
 * | The Alchemist                  | 9780061122415 | Penguin RH |    3 |  32.97 |   5.00 |       1 |
 * | Harry Potter and the ...       | 9781408855652 | Bloomsbury |    2 |  25.98 |   5.00 |       2 |
 * | Homo Deus                      | 9780062464316 | Penguin RH |    1 |  19.50 |   3.00 |       1 |
 * | Sapiens: A Brief History ...   | 9780062316097 | Penguin RH |    1 |  18.00 |   5.00 |       1 |
 * | Norwegian Wood                 | 9780375704024 | Penguin RH |    1 |  14.99 |   4.00 |       1 |
 * +--------------------------------+---------------+------------+------+--------+--------+---------+
 * (8 rows; column names and publisher names are shortened here)
 */

-- Query 10: Monthly revenue for every month of the current year (months with no sales show 0).
-- Uses a recursive CTE for months 1-12, LEFT JOINs, GROUP BY and date functions. Cancelled orders are excluded.
-- Note: the sample orders are dated 2026, so run it in 2026 to see non-zero rows.
WITH RECURSIVE months AS (
    SELECT 1 AS month_number
    UNION ALL
    SELECT month_number + 1 FROM months WHERE month_number < 12
)
SELECT
    mo.month_number,
    MONTHNAME(DATE_ADD(MAKEDATE(YEAR(CURDATE()), 1), INTERVAL mo.month_number - 1 MONTH)) AS month_name,
    COUNT(DISTINCT o.id)              AS order_count,
    COALESCE(SUM(oi.quantity), 0)     AS items_sold,
    COALESCE(SUM(oi.subtotal), 0)     AS total_revenue
FROM months mo
LEFT JOIN orders o ON MONTH(o.order_date) = mo.month_number
                  AND YEAR(o.order_date) = YEAR(CURDATE())
                  AND o.status <> 'cancelled'
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY mo.month_number
ORDER BY mo.month_number;
/*
 * +--------------+------------+-------------+------------+---------------+
 * | month_number | month_name | order_count | items_sold | total_revenue |
 * +--------------+------------+-------------+------------+---------------+
 * |            1 | January    |           1 |          3 |         55.50 |
 * |            2 | February   |           2 |          4 |         61.48 |
 * |            3 | March      |           2 |          6 |        123.97 |
 * |            4 | April      |           0 |          0 |          0.00 |
 * |      5 to 12| ...        |           0 |          0 |          0.00 |
 * +--------------+------------+-------------+------------+---------------+
 * (12 rows; April is 0 because that order was cancelled)
 */