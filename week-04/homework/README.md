# Week 04 - Homework 04: University Database

## Task

Design a MySQL schema for a university course registration system and fill it with sample data.

## Files

| File                | Purpose                                                          |
| ------------------- | ---------------------------------------------------------------- |
| `university_db.sql` | Creates university_db with 6 tables, constraints and sample data |

## How to run

1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin and select the SQL tab.
3. Paste the content of `university_db.sql` and click Go (or use Import).

## What I built

- Tables: departments, semesters, instructors, students, courses and enrollments.
- Primary keys, foreign keys with ON DELETE / ON UPDATE actions, UNIQUE, NOT NULL, DEFAULT and CHECK constraints.
- Sample data: 5 departments, 6 instructors, 8 students, 8 courses, 5 semesters and 14 enrollments.

## What I learned

- How to model one-to-many and many-to-many relationships with foreign keys and a junction table.
- How to choose data types such as DECIMAL(3,2) for GPA and ENUM for gender.

## Problems and how I solved them

- Write here any real problem you had (for example the MySQL service not starting).

## Demo video

<https://youtu.be/CtUwFM0Grso>
