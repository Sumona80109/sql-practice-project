# SQL Practice Project

## Project Overview

This project is part of my SQL and backend development learning journey. It uses PostgreSQL to practise SQL queries, database operations, and data analysis.

## Technologies Used

- PostgreSQL 16
- Docker
- DBeaver
- Visual Studio Code
- Git and GitHub

## Project Files

| **File** | **Description** |
|---|---|
| `schema.sql` | Creates the database tables and indexes. |
| `seed.sql` | Generates and inserts sample data into the tables. |
| `exercises.sql` | Contains basic SQL practice queries. |
| `exercises_2.sql` | Contains SQL exercises on Joins and Aggregations. |
| `exercises_3.sql` | Contains Schema Design, DDL, Constraints, CRUD, Indexes, and Transactions exercises. |

## Database Tables

The project uses five tables:

- `users`
- `products`
- `orders`
- `documents`
- `reviews` (created in exercises_3.sql)

## SQL Concepts Practised

### Basic SQL
- SELECT
- WHERE
- AND
- ORDER BY
- ASC and DESC
- LIMIT
- LIKE
- BETWEEN
- OFFSET
- Primary Keys and Foreign Keys

### Joins and Aggregations
- INNER JOIN
- LEFT JOIN
- GROUP BY
- COUNT()
- SUM()
- AVG()
- HAVING
- Subqueries
- IS NULL
- DATE()

### Schema Design, DDL and CRUD
- CREATE TABLE
- ALTER TABLE
- INSERT
- UPDATE
- DELETE
- CHECK Constraints
- Composite Primary Keys
- Foreign Key Constraints
- Indexes
- Transactions (BEGIN, COMMIT, ROLLBACK)

## How to Run

1. Start the PostgreSQL Docker container.
2. Create the database tables by running `schema.sql`.
3. Insert sample data by running `seed.sql`.
4. Run the basic SQL practice queries from `exercises.sql`.
5. Run the Joins and Aggregations exercises from `exercises_2.sql`.
6. Run the Schema Design, DDL and CRUD exercises from `exercises_3.sql` when setting up a fresh practice database. Review the statements before execution because some modify existing data.

## Learning Objectives

- Understand relational database structures and relationships.
- Practise retrieving and filtering data using SQL.
- Learn to combine data from multiple tables.
- Perform calculations and aggregations.
- Write SQL queries for basic data analysis and reporting.
- Learn database schema design and modification.
- Understand constraints, indexes, and transactions.