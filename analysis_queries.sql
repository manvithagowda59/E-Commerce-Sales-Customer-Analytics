-- 1. Calculate Total Sales Revenue

SELECT
    SUM(total_amount) AS total_revenue
FROM orders
WHERE order_status = 'Delivered';
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;
-- 3. Total Revenue by Customer

SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM orders
WHERE order_status = 'Delivered'
GROUP BY customer_id;
-- 4. Best-Selling Products

SELECT
    product_id,
    SUM(quantity) AS total_quantity_sold
FROM order_items
GROUP BY product_id
ORDER BY total_quantity_sold DESC;
-- 5. Revenue by Product Category

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;
-- 6. Monthly Sales Revenue

SELECT
    MONTH(order_date) AS month_number,
    SUM(total_amount) AS monthly_revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY MONTH(order_date)
ORDER BY month_number;
-- 7. Customers Who Placed More Than One Order

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
-- 8. Average Order Value

SELECT
    AVG(total_amount) AS average_order_value
FROM orders
WHERE order_status = 'Delivered';
-- 9. Most Expensive Product

SELECT
    product_name,
    price
FROM products
ORDER BY price DESC
LIMIT 1;
-- 10. Products with Low Stock

SELECT
    product_name,
    stock_quantity
FROM products
WHERE stock_quantity < 30;
-- 11. Revenue by Order Status

SELECT
    order_status,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY order_status;
-- 12. Customer Order Details

SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id;
    -- 13. Top 5 Customers by Spending

SELECT
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;
-- 14. Products Never Ordered

SELECT
    p.product_name
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
-- 15. Total Quantity Sold by Each Product

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;
-- 16. Revenue by Product

SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;
-- 17. Revenue by City

SELECT
    c.city,
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY total_revenue DESC;
-- 18. Orders Above Average Value

SELECT
    order_id,
    total_amount
FROM orders
WHERE order_status = 'Delivered'
AND total_amount > (
    SELECT AVG(total_amount)
    FROM orders
    WHERE order_status = 'Delivered'
)
ORDER BY total_amount DESC;
-- 19. Quantity Sold by Category

SELECT
    p.category,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY total_quantity_sold DESC;
-- 20. Complete Order Information

SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    c.city,
    o.order_date,
    o.order_status,
    o.total_amount
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;