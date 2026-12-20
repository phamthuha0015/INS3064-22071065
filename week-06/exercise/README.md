# Week 06 - Exercise 06: Database Design

## Task

Design three databases: a blog, an e-commerce store, and a normalization exercise.

## Files

| File                     | Purpose                                                  |
| ------------------------ | -------------------------------------------------------- |
| `session06_exercise.sql` | Exercise A (blog_db), B (ecommerce_db), C (normalize_db) |

## How to run

1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin, select the SQL tab.
3. Paste the content of `session06_exercise.sql` and click Go.

## What I built

- A: blog tables with a junction table post_tags (composite primary key).
- B: e-commerce tables with a self-referencing category, price snapshot in order_items and indexes.
- C: a denormalized table converted to 3NF (students, instructors, courses, enrollments).

## What I learned

- Differences between 1NF, 2NF and 3NF, and how to remove partial and transitive dependencies.
- How to model 1:N and M:N relationships.

## Problems and how I solved them

- Write here any real problem you had.

## Demo video

<YouTube URL>
