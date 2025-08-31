import mysql.connector
import pandas as pd
import numpy as np

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="yourpassword",
    database="ecommerce"
)

customers = pd.read_sql("SELECT * FROM customers", conn)
orders = pd.read_sql("SELECT * FROM orders", conn)

df = orders.merge(customers, on="customer_id")
df["revenue"] = df["price"] * df["quantity"]

print("Merged Data:")
print(df)

monthly_revenue = df.groupby(pd.to_datetime(df["order_date"]).dt.to_period("M"))["revenue"].sum()
print("\n Monthly Revenue:\n", monthly_revenue)

top_products = df.groupby("product")["quantity"].sum().sort_values(ascending=False).head(5)
print("\n Top 5 Best-Selling Products:\n", top_products)

loyal_customers = df.groupby("name")["order_id"].count().sort_values(ascending=False)
print("\n Loyal Customers (Highest Orders):\n", loyal_customers)

category_sales = df.groupby("category")["revenue"].sum()
print("\n Category-wise Sales:\n", category_sales)

city_sales = df.groupby("city")["revenue"].sum()
print("\n City-wise Sales:\n", city_sales)

conn.close()
