# Week 04 - Exercise 04: Introduction to MySQL

## Task

Create three small databases to practice CREATE DATABASE, CREATE TABLE, data types and constraints.

## Files

| File                     | Purpose                                                      |
| ------------------------ | ------------------------------------------------------------ |
| `session04_exercise.sql` | Exercise A (student_management), B (shop_db), C (library_db) |

## How to run

1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin, select the SQL tab.
3. Paste the content of `session04_exercise.sql` and click Go.

## What I built

- A: classes and students tables with a foreign key (ON DELETE SET NULL).
- B: categories and products tables with DECIMAL price, default stock and an updated_at timestamp.
- C: books, members and borrowings tables with RESTRICT foreign keys and a status ENUM.

## What I learned

- How to write CREATE TABLE statements with keys and constraints.
- How foreign key actions like SET NULL and RESTRICT behave.

## Problems and how I solved them

- Write here any real problem you had.

## Demo video

<https://youtu.be/Ksu5NvKmsKg>
