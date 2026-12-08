import mysql.connector
import pandas as pd

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Manvi@11",
    database="ecommerce_db"
)
query = "SELECT * FROM order_items"

df = pd.read_sql(query, connection)

print(df)

connection.close()