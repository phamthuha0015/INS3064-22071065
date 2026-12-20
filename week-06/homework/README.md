# Week 06 - Homework 06: Online Bookstore Database

## Task

Design an online bookstore database: ERD, 3NF normalization, full schema and sample data.

## Files

| File               | Purpose                                                       |
| ------------------ | ------------------------------------------------------------- |
| `bookstore_erd.md` | Text-based ERD with entities, attributes and cardinality      |
| `bookstore_db.sql` | Creates bookstore_db (10 tables), constraints and sample data |

## How to run

1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin and select the SQL tab.
3. Paste the content of `bookstore_db.sql` and click Go.

## What I built

- 10 tables: authors, publishers, categories, books, book_authors, book_categories, customers, orders, order_items, reviews.
- Two many-to-many relationships resolved by junction tables with composite primary keys.
- Constraints: PRIMARY KEY, FOREIGN KEY with ON DELETE/UPDATE, UNIQUE, CHECK, DEFAULT and a generated subtotal column.
- Sample data: 8 books, 6 authors, 4 publishers, 5 categories, 5 customers, 6 orders, 13 order items, 10 reviews.

## What I learned

- How to turn requirements into an ERD and normalize it to 3NF.
- How to choose ON DELETE actions: CASCADE, SET NULL and RESTRICT.

## Problems and how I solved them

- Write here any real problem you had.

## Demo video

<YouTube URL>
