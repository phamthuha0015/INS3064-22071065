# Online Bookstore - Entity-Relationship Diagram

- Student: Pham Thi Thu Ha (22071065)
- Database: `bookstore_db` (10 tables, Third Normal Form)

## 1. Diagram (text notation)

`PK` = primary key, `FK` = foreign key, `1` = one, `N` = many.

```
 publishers 1 ────────< N books N >──────── M authors
                           │                    (via book_authors)
                           │
                           N >──── M categories
                           │        (via book_categories)
                           │        categories 1 ──< N categories (parent_id)
                           │
        customers 1 ──< N reviews N >── 1 books
            │
            1
            │
            N
         orders 1 ──< N order_items N >── 1 books
```

Full relationship chain:

```
publishers (1) ──< (N) books
books (M) ──< book_authors >── (N) authors
books (M) ──< book_categories >── (N) categories
categories (1) ──< (N) categories            [self reference: sub-genres]
customers (1) ──< (N) orders (1) ──< (N) order_items >── (1) books
customers (1) ──< (N) reviews >── (1) books
```

## 2. Entities and attributes

### authors

| Column      | Key | Description      |
| ----------- | --- | ---------------- |
| id          | PK  | Author id        |
| name        |     | Author full name |
| biography   |     | Short biography  |
| nationality |     | Country          |
| birth_year  |     | Year of birth    |

### publishers

| Column  | Key | Description           |
| ------- | --- | --------------------- |
| id      | PK  | Publisher id          |
| name    |     | Unique publisher name |
| address |     | Office address        |
| website |     | Website URL           |

### categories

| Column      | Key                 | Description                          |
| ----------- | ------------------- | ------------------------------------ |
| id          | PK                  | Category id                          |
| name        |                     | Unique category name                 |
| description |                     | Description                          |
| parent_id   | FK -> categories.id | Parent category (NULL for top level) |

### books

| Column           | Key                 | Description                   |
| ---------------- | ------------------- | ----------------------------- |
| id               | PK                  | Book id                       |
| publisher_id     | FK -> publishers.id | One publisher per book        |
| title            |                     | Book title                    |
| isbn             |                     | Unique ISBN                   |
| price            |                     | Price, must be > 0            |
| stock            |                     | Copies in stock, must be >= 0 |
| publication_date |                     | Publication date              |

### book_authors (junction, M:N books-authors)

| Column    | Key                  | Description |
| --------- | -------------------- | ----------- |
| book_id   | PK, FK -> books.id   |             |
| author_id | PK, FK -> authors.id |             |

### book_categories (junction, M:N books-categories)

| Column      | Key                     | Description |
| ----------- | ----------------------- | ----------- |
| book_id     | PK, FK -> books.id      |             |
| category_id | PK, FK -> categories.id |             |

### customers

| Column        | Key | Description                        |
| ------------- | --- | ---------------------------------- |
| id            | PK  | Customer id                        |
| full_name     |     | Customer name                      |
| email         |     | Unique email                       |
| password_hash |     | Hashed password (never plain text) |
| phone         |     | Phone number                       |
| address       |     | Home address                       |
| created_at    |     | Registration time                  |

### orders

| Column           | Key                | Description                               |
| ---------------- | ------------------ | ----------------------------------------- |
| id               | PK                 | Order id                                  |
| customer_id      | FK -> customers.id | Who placed the order                      |
| order_date       |                    | Date of the order                         |
| status           |                    | pending / shipped / delivered / cancelled |
| shipping_address |                    | Address used for this order               |
| total_amount     |                    | Order total (snapshot at purchase time)   |

### order_items

| Column     | Key             | Description                              |
| ---------- | --------------- | ---------------------------------------- |
| id         | PK              | Line item id                             |
| order_id   | FK -> orders.id | Parent order                             |
| book_id    | FK -> books.id  | Book bought                              |
| quantity   |                 | Number of copies, > 0                    |
| unit_price |                 | Price at the time of purchase            |
| subtotal   |                 | quantity x unit_price (generated column) |

### reviews

| Column      | Key                | Description   |
| ----------- | ------------------ | ------------- |
| id          | PK                 | Review id     |
| customer_id | FK -> customers.id | Reviewer      |
| book_id     | FK -> books.id     | Reviewed book |
| rating      |                    | 1 to 5        |
| comment     |                    | Review text   |
| review_date |                    | Date written  |

A customer can review a given book only once (`UNIQUE (customer_id, book_id)`).

## 3. Relationships and cardinality

| Relationship                | Cardinality | How it is implemented            |
| --------------------------- | ----------- | -------------------------------- |
| publisher publishes books   | 1:N         | `books.publisher_id` FK          |
| books written by authors    | M:N         | junction table `book_authors`    |
| books belong to categories  | M:N         | junction table `book_categories` |
| category has sub-categories | 1:N         | `categories.parent_id` self FK   |
| customer places orders      | 1:N         | `orders.customer_id` FK          |
| order contains items        | 1:N         | `order_items.order_id` FK        |
| book appears in order items | 1:N         | `order_items.book_id` FK         |
| customer writes reviews     | 1:N         | `reviews.customer_id` FK         |
| book receives reviews       | 1:N         | `reviews.book_id` FK             |

`orders` and `books` are M:N through `order_items`.

## 4. Why this design is in 3NF

- **1NF:** every column holds one atomic value. Several authors or categories per book are not stored in one column; they are rows in junction tables.
- **2NF:** junction tables have only key columns, so nothing depends on part of a key. Other tables use a single-column surrogate key `id`.
- **3NF:** non-key columns depend only on the key. Example: the publisher name and website are stored once in `publishers`, not in `books`. `books` stores only `publisher_id`.
- `order_items.unit_price` is a historical price snapshot, not a copy of `books.price`, so old orders keep their original price. `orders.total_amount` is also a snapshot of the order total at purchase time.
