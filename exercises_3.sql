
-- ============================================
-- SQL Practice Project
-- Exercises 3: Schema Design, DDL & CRUD
-- ============================================


-- 1. Design a reviews table

CREATE TABLE IF NOT EXISTS reviews (
    user_id INTEGER REFERENCES users(id),
    product_id INTEGER REFERENCES products(id),
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    PRIMARY KEY (user_id, product_id)
);

-- Make rating mandatory
ALTER TABLE reviews
ALTER COLUMN rating SET NOT NULL;


-- 2. Add a phone_number column to users

ALTER TABLE users
ADD COLUMN phone_number TEXT;


-- 3. Add a CHECK constraint to orders

ALTER TABLE orders
ADD CONSTRAINT check_quantity_max
CHECK (quantity <= 10);


-- 4. Insert a new product

INSERT INTO products (name, category, price, stock)
VALUES ('Studio Desk Lamp', 'Office', 45.50, 25)
RETURNING id;


-- 5. Increase Furniture prices by 10%

UPDATE products
SET price = price * 1.10
WHERE category = 'Furniture';


-- 6. Cancel pending orders older than 30 days

UPDATE orders
SET status = 'cancelled'
WHERE status = 'pending'
AND created_at < NOW() - INTERVAL '30 days';



-- 7. Test foreign key protection

-- Find products that are referenced by orders
SELECT p.id, p.name, o.id AS order_id
FROM products p
JOIN orders o
ON p.id = o.product_id;

-- Try deleting a referenced product
-- DELETE FROM products WHERE id = 1;

-- Actual result:
-- SQL Error [23503]: update or delete on table "products"
-- violates foreign key constraint "orders_product_id_fkey"
-- on table "orders".
-- Detail: Key (id)=(1) is still referenced from table "orders".

-- Explanation:
-- PostgreSQL prevents deleting a product while an order
-- still references it, maintaining referential integrity.

-- 8. Create a composite index

CREATE INDEX idx_orders_status_created_at
ON orders (status, created_at);


-- 9. Transaction: Create an order and reduce stock

BEGIN;


INSERT INTO orders (user_id, product_id, quantity, status)
VALUES (1, 1, 2, 'pending');


UPDATE products
SET stock = stock - 2
WHERE id = 1
RETURNING id, name, stock;


COMMIT;

