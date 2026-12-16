
-- ============================================
-- SQL PRACTICE PROJECT
-- Exercises: SELECT, WHERE, ORDER BY, LIMIT
-- ============================================


-- Exercise 1: Find all admin users

SELECT email, full_name
FROM users
WHERE role = 'admin';


-- Exercise 2: Find affordable electronics

SELECT name, price
FROM products
WHERE category = 'Electronics'
AND price < 50
ORDER BY price ASC;


-- Exercise 3: Find the 10 newest user accounts

SELECT email, created_at
FROM users
ORDER BY created_at DESC
LIMIT 10;


-- Exercise 4: Find keyboard products

SELECT name, category, price
FROM products
WHERE name LIKE '%Keyboard%'
ORDER BY name ASC;


-- Exercise 5: Find users whose names start with A

SELECT email, full_name
FROM users
WHERE full_name LIKE 'A%';


-- Exercise 6: Find the 5 cheapest furniture products

SELECT name, price
FROM products
WHERE category = 'Furniture'
ORDER BY price ASC
LIMIT 5;


-- Exercise 7: Find products priced between 100 and 200

SELECT name, category, price
FROM products
WHERE price BETWEEN 100 AND 200
ORDER BY price DESC
LIMIT 10;


-- Exercise 8: Find the 6th to 10th most expensive products

SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 5 OFFSET 5;


-- Exercise 9: Conceptual question
-- orders.user_id references users.id.
-- users.id is the Primary Key (PK).
-- orders.user_id is the Foreign Key (FK).
