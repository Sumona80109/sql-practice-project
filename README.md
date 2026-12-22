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

## Database Tables

The database contains four tables:

- `users`
- `products`
- `orders`
- `documents`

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

## How to Run

1. Start the PostgreSQL Docker container.
2. Create the database tables by running `schema.sql`.
3. Insert sample data by running `seed.sql`.
4. Run the basic SQL practice queries from `exercises.sql`.
5. Run the Joins and Aggregations exercises from `exercises_2.sql`.

## Learning Objectives

- Understand relational database structures and relationships.
- Practise retrieving and filtering data using SQL.
- Learn to combine data from multiple tables.
- Perform calculations and aggregations.
- Write SQL queries for basic data analysis and reporting.