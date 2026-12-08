
import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Manvi@11",
    database="ecommerce_db"
)

# 1. Overall Sales Analysis
query = """
SELECT *
FROM orders
WHERE order_status = 'Delivered'
"""

df = pd.read_sql(query, connection)

total_revenue = df["total_amount"].sum()
total_orders = len(df)

print("Total Delivered Orders:", total_orders)
print("Total Sales Revenue: ₹", total_revenue)

average_order_value = df["total_amount"].mean()
print("Average Order Value: ₹", round(average_order_value, 2))

print("Highest Order Value: ₹", df["total_amount"].max())
print("Lowest Order Value: ₹", df["total_amount"].min())


# 2. Highest Spending Customer
query = """
SELECT c.first_name, c.last_name,
SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 1
"""

top_customer = pd.read_sql(query, connection)

print("\nHighest Spending Customer:")
print(top_customer)


# 3. Best Selling Product
query = """
SELECT p.product_name,
SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC
LIMIT 1
"""

best_product = pd.read_sql(query, connection)

print("\nBest Selling Product:")
print(best_product)


# 4. Revenue by Product Category
query = """
SELECT p.category,
SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC
"""

category_revenue = pd.read_sql(query, connection)

print("\nRevenue by Product Category:")
print(category_revenue)


# 5. Monthly Sales Revenue
query = """
SELECT
    MONTHNAME(order_date) AS month,
    SUM(total_amount) AS monthly_revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date)
"""

monthly_sales = pd.read_sql(query, connection)

print("\nMonthly Sales Revenue:")
print(monthly_sales)


# 6. Revenue by City
query = """
SELECT c.city,
SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY total_revenue DESC
"""

city_revenue = pd.read_sql(query, connection)

print("\nRevenue by City:")
print(city_revenue)


# 7. Monthly Sales Chart
# 7. Repeat Customer Analysis
# Cancelled Orders Analysis

query = """
SELECT
    COUNT(*) AS cancelled_orders,
    SUM(total_amount) AS cancelled_revenue
FROM orders
WHERE order_status = 'Cancelled'
"""

cancelled_orders = pd.read_sql(query, connection)

print("\nCancelled Orders Analysis:")
print(cancelled_orders)

query = """
SELECT
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC
"""

repeat_customers = pd.read_sql(query, connection)

print("\nRepeat Customers:")
print(repeat_customers)
plt.figure(figsize=(10, 5))
plt.bar(monthly_sales["month"], monthly_sales["monthly_revenue"])
plt.title("Monthly Sales Revenue")
plt.xlabel("Month")
plt.ylabel("Revenue (₹)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("monthly_sales.png")
plt.show()


# 8. Category Revenue Chart
plt.figure(figsize=(8, 5))
plt.bar(category_revenue["category"], category_revenue["total_revenue"])
plt.title("Revenue by Product Category")
plt.xlabel("Category")
plt.ylabel("Revenue (₹)")
plt.xticks(rotation=30)
plt.tight_layout()
plt.savefig("category_revenue.png")
plt.show()


# 9. City Revenue Chart
plt.figure(figsize=(10, 5))
plt.bar(city_revenue["city"], city_revenue["total_revenue"])
plt.title("Revenue by City")
plt.xlabel("City")
plt.ylabel("Revenue (₹)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("city_revenue.png")
plt.show()


connection.close()
