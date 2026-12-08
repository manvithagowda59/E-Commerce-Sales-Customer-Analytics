USE ecommerce_db;

INSERT INTO orders
(customer_id, order_date, order_status, total_amount)
VALUES
(1, '2025-01-12', 'Delivered', 57000),
(2, '2025-01-18', 'Delivered', 25000),
(3, '2025-02-08', 'Delivered', 5000),
(4, '2025-02-15', 'Delivered', 3000),
(5, '2025-03-05', 'Delivered', 55000),
(6, '2025-03-12', 'Delivered', 800),
(7, '2025-03-25', 'Delivered', 7000),
(8, '2025-04-05', 'Delivered', 3500),
(9, '2025-04-18', 'Delivered', 3000),
(10, '2025-05-05', 'Delivered', 25000),
(1, '2025-05-15', 'Delivered', 5000),
(2, '2025-06-06', 'Delivered', 2000),
(11, '2025-06-20', 'Delivered', 55000),
(12, '2025-07-08', 'Delivered', 1500),
(13, '2025-07-22', 'Delivered', 7000),
(14, '2025-08-10', 'Delivered', 3500),
(15, '2025-08-25', 'Delivered', 25000),
(3, '2025-09-05', 'Delivered', 800),
(4, '2025-09-18', 'Cancelled', 3000),
(5, '2025-10-02', 'Delivered', 55000);
SELECT COUNT(*) FROM orders;