USE ecommerce_db;

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 1, 2000),
(2, 2, 1, 25000),
(3, 3, 1, 2000),
(3, 4, 1, 3000),
(4, 5, 1, 3000),
(5, 1, 1, 55000),
(6, 6, 1, 800),
(7, 8, 1, 7000),
(8, 10, 1, 3500),
(9, 5, 1, 3000),
(10, 2, 1, 25000),
(11, 4, 1, 5000),
(12, 3, 1, 2000),
(13, 1, 1, 55000),
(14, 7, 1, 1500),
(15, 8, 1, 7000),
(16, 10, 1, 3500),
(17, 2, 1, 25000),
(18, 6, 1, 800),
(19, 5, 1, 3000),
(20, 1, 1, 55000);
SELECT COUNT(*) FROM order_items;
SELECT * FROM order_items;
USE ecommerce_db;

TRUNCATE TABLE order_items;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM order_items;
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM order_items) AS total_order_items;