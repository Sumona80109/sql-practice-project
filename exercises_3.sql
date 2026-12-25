
-- ============================================
-- SQL Practice Project
-- Exercises 3: Schema Design, DDL & CRUD
-- ============================================


-- 1. Design a reviews table

CREATE TABLE reviews (
    user_id INTEGER REFERENCES users(id),
    product_id INTEGER REFERENCES products(id),
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    PRIMARY KEY (user_id, product_id)
);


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
-- First, find products that have orders.

SELECT p.id, p.name, o.id AS order_id
FROM products p
JOIN orders o
ON p.id = o.product_id;

-- Try deleting a referenced product.
-- Expected: Foreign key constraint error.
-- Keep this statement commented out to avoid
-- stopping the rest of the script.

-- DELETE FROM products WHERE id = 1;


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
AND stock >= 2
RETURNING id, name, stock;

-- If the UPDATE returns no rows, execute ROLLBACK
-- instead of COMMIT.
-- If both operations succeed, execute COMMIT.

COMMIT;
