
------------------------------------------------

SELECT * FROM customers
WHERE full_name ILIKE '%Minh%';

------------------------------------------------

SELECT * FROM products
WHERE price BETWEEN 2000000 AND 10000000;

------------------------------------------------

SELECT * FROM customers
WHERE phone IS NULL;

------------------------------------------------

SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

------------------------------------------------

SELECT * FROM orders
ORDER BY order_id
LIMIT 5
OFFSET 5;

------------------------------------------------

SELECT city, COUNT(*) FROM customers
GROUP BY city;

------------------------------------------------

SELECT * FROM orders
WHERE order_date BETWEEN '2025-07-01' AND '2025-07-10';

------------------------------------------------

SELECT * FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_details od
    WHERE od.product_id = p.product_id
);

------------------------------------------------