
-- Exercise 1: Find all orders with user emails and product names

SELECT
    orders.id,
    users.email,
    products.name,
    orders.quantity
FROM orders
JOIN users
    ON orders.user_id = users.id
JOIN products
    ON orders.product_id = products.id;


-- Exercise 2: Find all orders sorted by order date (earliest first)

SELECT
    orders.id,
    users.email,
    products.name,
    orders.quantity,
    DATE(orders.created_at) AS order_date
FROM orders
JOIN users
    ON orders.user_id = users.id
JOIN products
    ON orders.product_id = products.id
ORDER BY order_date ASC;


-- Exercise 3: Find users who have never placed an order

SELECT
    users.email
FROM users
LEFT JOIN orders
    ON users.id = orders.user_id
WHERE orders.id IS NULL;


-- Exercise 4: Count orders by status, most common first

SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;


-- Exercise 5: Calculate total revenue for each product category

SELECT
    products.category,
    SUM(products.price * orders.quantity) AS total_revenue
FROM orders
JOIN products
    ON orders.product_id = products.id
GROUP BY products.category
ORDER BY total_revenue DESC;


-- Exercise 6: Find the 5 customers who ordered the most items

SELECT
    users.email,
    SUM(orders.quantity) AS total_items
FROM users
JOIN orders
    ON users.id = orders.user_id
GROUP BY users.email
ORDER BY total_items DESC
LIMIT 5;


-- Exercise 7: Find product categories with above-average prices

SELECT
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > (
    SELECT AVG(price)
    FROM products
);


-- Exercise 8: Find users who have placed more than 40 orders

SELECT
    users.email,
    COUNT(orders.id) AS total_orders
FROM users
JOIN orders
    ON users.id = orders.user_id
GROUP BY users.email
HAVING COUNT(orders.id) > 40
ORDER BY total_orders DESC;


-- Exercise 9: Find products that have never been ordered

SELECT
    products.name
FROM products
LEFT JOIN orders
    ON products.id = orders.product_id
WHERE orders.id IS NULL;
