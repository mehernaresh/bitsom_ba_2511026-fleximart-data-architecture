"""
ETL Pipeline for FlexiMart
Student ID: bitsom_ba_2511026
Name: Meher

Dependencies:
    pip install pandas mysql-connector-python python-dateutil
"""

import pandas as pd
import re
import mysql.connector
from datetime import datetime

# ---------------------------
# Helper functions
# ---------------------------

def clean_phone(phone):
    """Standardize phone numbers to +91-XXXXXXXXXX format."""
    if pd.isna(phone):
        return None
    digits = re.sub(r'\D', '', str(phone))
    digits = digits.lstrip("0")
    if len(digits) == 10:
        return "+91-" + digits
    elif len(digits) > 10 and digits.startswith("91"):
        return "+91-" + digits[-10:]
    return None

def parse_date_safe(date_str):
    """Convert mixed date formats to YYYY-MM-DD."""
    if pd.isna(date_str):
        return None
    try:
        return pd.to_datetime(date_str, dayfirst=True, errors="coerce").strftime("%Y-%m-%d")
    except Exception:
        return None

def std_category(cat):
    """Standardize product categories."""
    if pd.isna(cat):
        return None
    return str(cat).strip().capitalize()

# ---------------------------
# Extract
# ---------------------------

customers = pd.read_csv("data/customers_raw.csv")
products = pd.read_csv("data/products_raw.csv")
sales = pd.read_csv("data/sales_raw.csv")

# ---------------------------
# Transform: Customers
# ---------------------------

cust_processed = len(customers)
cust_dupes = customers.duplicated(subset=["customer_id"]).sum()
customers.drop_duplicates(subset=["customer_id"], inplace=True)

missing_emails = customers["email"].isna().sum()
customers["email"] = customers.apply(
    lambda r: r["email"] if pd.notna(r["email"]) else f"unknown_{r['customer_id']}@fleximart.com",
    axis=1
)
customers["phone"] = customers["phone"].apply(clean_phone)
invalid_phones = customers["phone"].isna().sum()
customers["registration_date"] = customers["registration_date"].apply(parse_date_safe)
invalid_dates_cust = customers["registration_date"].isna().sum()

# ---------------------------
# Transform: Products
# ---------------------------

prod_processed = len(products)
prod_dupes = products.duplicated(subset=["product_id"]).sum()
products.drop_duplicates(subset=["product_id"], inplace=True)

missing_categories = products["category"].isna().sum()
products["category"] = products["category"].apply(std_category)

products["price"] = pd.to_numeric(products["price"], errors="coerce")
invalid_prices = products["price"].isna().sum()
products["price"].fillna(products["price"].median(), inplace=True)

products["stock_quantity"] = pd.to_numeric(products["stock_quantity"], errors="coerce").fillna(0).astype(int)

# ---------------------------
# Transform: Sales
# ---------------------------

sales_processed = len(sales)
sales_dupes = sales.duplicated(subset=["transaction_id"]).sum()
sales.drop_duplicates(subset=["transaction_id"], inplace=True)

missing_keys = sales[["customer_id","product_id"]].isna().sum().sum()
sales.dropna(subset=["customer_id", "product_id"], inplace=True)

sales["transaction_date"] = sales["transaction_date"].apply(parse_date_safe)
invalid_dates_sales = sales["transaction_date"].isna().sum()

sales["quantity"] = pd.to_numeric(sales["quantity"], errors="coerce").fillna(0).astype(int)
sales["unit_price"] = pd.to_numeric(sales["unit_price"], errors="coerce")
invalid_unit_prices = sales["unit_price"].isna().sum()
sales["subtotal"] = sales["quantity"] * sales["unit_price"]

# ---------------------------
# Data Quality Report
# ---------------------------

report_path = "part1-database-etl/data_quality_report.txt"
with open(report_path, "w") as f:
    f.write("=== FlexiMart Data Quality Report ===\n\n")

    f.write("--- CUSTOMERS ---\n")
    f.write(f"Records processed: {cust_processed}\n")
    f.write(f"Duplicates dropped: {cust_dupes}\n")
    f.write(f"Missing emails filled: {missing_emails}\n")
    f.write(f"Invalid phones: {invalid_phones}\n")
    f.write(f"Invalid registration dates: {invalid_dates_cust}\n\n")

    f.write("--- PRODUCTS ---\n")
    f.write(f"Records processed: {prod_processed}\n")
    f.write(f"Duplicates dropped: {prod_dupes}\n")
    f.write(f"Missing categories: {missing_categories}\n")
    f.write(f"Invalid prices corrected: {invalid_prices}\n\n")

    f.write("--- SALES ---\n")
    f.write(f"Records processed: {sales_processed}\n")
    f.write(f"Duplicates dropped: {sales_dupes}\n")
    f.write(f"Missing customer/product IDs removed: {missing_keys}\n")
    f.write(f"Invalid transaction dates: {invalid_dates_sales}\n")
    f.write(f"Invalid unit prices: {invalid_unit_prices}\n\n")

print(f"Data quality report generated: {report_path}")

# ---------------------------
# Load into MySQL
# ---------------------------

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="sr1n1v@s",
    database="fleximart"
)
cursor = conn.cursor()

# Insert customers
for _, row in customers.iterrows():
    cursor.execute("""
        INSERT INTO customers (first_name, last_name, email, phone, city, registration_date)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (row["first_name"], row["last_name"], row["email"], row["phone"], row["city"], row["registration_date"]))

# Insert products
for _, row in products.iterrows():
    cursor.execute("""
        INSERT INTO products (product_name, category, price, stock_quantity)
        VALUES (%s, %s, %s, %s)
    """, (row["product_name"], row["category"], row["price"], row["stock_quantity"]))

# Insert orders + order_items
for _, row in sales.iterrows():
    cursor.execute("""
        INSERT INTO orders (customer_id, order_date, total_amount, status)
        VALUES (%s, %s, %s, %s)
    """, (row["customer_id"].replace("C",""), row["transaction_date"], row["subtotal"], row["status"]))
    order_id = cursor.lastrowid

    cursor.execute("""
        INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
        VALUES (%s, %s, %s, %s, %s)
    """, (order_id, row["product_id"].replace("P",""), row["quantity"], row["unit_price"], row["subtotal"]))

conn.commit()
cursor.close()
conn.close()

print("ETL pipeline executed successfully.")