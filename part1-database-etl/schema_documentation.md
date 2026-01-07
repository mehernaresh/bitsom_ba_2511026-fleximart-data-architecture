# FlexiMart Relational Schema Documentation

**Student ID:** bitsom_ba_2511026  
**Name:** Meher  

---

## 1. Customers Table
- **Purpose:** Stores customer master data for all registered users.  
- **Primary Key:** `customer_id` (surrogate integer key).  
- **Attributes:**  
  - `first_name`, `last_name` – basic identity fields.  
  - `email` – unique contact, cleaned during ETL.  
  - `phone` – standardized to +91 format.  
  - `city` – customer location.  
  - `registration_date` – date of account creation.  
- **Notes:** Deduplication and missing email handling were part of ETL.  

---

## 2. Products Table
- **Purpose:** Holds catalog of items available for sale.  
- **Primary Key:** `product_id` (surrogate integer key).  
- **Attributes:**  
  - `product_name` – descriptive name.  
  - `category` – standardized values (Electronics, Fashion, Groceries).  
  - `price` – numeric, cleaned and imputed if missing.  
  - `stock_quantity` – integer, defaulted to 0 if null.  
- **Notes:** Categories normalized during ETL to ensure consistency.  

---

## 3. Orders Table
- **Purpose:** Represents sales transactions at the order level.  
- **Primary Key:** `order_id` (auto‑increment).  
- **Foreign Keys:**  
  - `customer_id` → Customers table.  
- **Attributes:**  
  - `order_date` – standardized to YYYY‑MM‑DD.  
  - `total_amount` – derived from order items.  
  - `status` – e.g., Completed, Pending, Cancelled.  
- **Notes:** Each order can contain multiple items.  

---

## 4. Order_Items Table
- **Purpose:** Line‑item details for each order.  
- **Primary Key:** `order_item_id` (auto‑increment).  
- **Foreign Keys:**  
  - `order_id` → Orders table.  
  - `product_id` → Products table.  
- **Attributes:**  
  - `quantity` – number of units sold.  
  - `unit_price` – price at time of sale.  
  - `subtotal` – calculated as quantity × unit_price.  
- **Notes:** Provides granularity for product‑level analysis.  

---

## 5. Relationships
- **Customers → Orders:** One‑to‑many (a customer can place multiple orders).  
- **Orders → Order_Items:** One‑to‑many (an order can contain multiple products).  
- **Products → Order_Items:** One‑to‑many (a product can appear in many orders).  

---

## 6. Design Rationale
- Surrogate integer keys used for simplicity and performance.  
- Separation of `Orders` and `Order_Items` supports both summary and detailed reporting.  
- Schema aligns with star schema principles, making it easy to extend into a warehouse later.  

---

## 2. Normalization Explanation

The FlexiMart relational schema has been designed to achieve **Third Normal Form (3NF)**, ensuring data integrity and minimizing redundancy. In 3NF, every non‑key attribute must depend on the primary key, and there should be no transitive dependencies.  

### Functional Dependencies
- **Customers**: `customer_id → first_name, last_name, email, phone, city, registration_date`  
- **Products**: `product_id → product_name, category, price, stock_quantity`  
- **Orders**: `order_id → customer_id, order_date, total_amount, status`  
- **Order_Items**: `(order_id, product_id) → quantity, unit_price, subtotal`  

### Why the Design is in 3NF
1. **Elimination of Redundancy**: Customer details are stored only once in the `customers` table, product details only once in `products`, and transactional data is split between `orders` and `order_items`. This separation prevents duplication of customer or product information across multiple orders.  
2. **Dependency on Keys**: All non‑key attributes depend directly on their respective primary keys. For example, in `products`, the price and category depend only on `product_id`. There are no attributes that depend on other non‑key attributes.  
3. **Avoidance of Anomalies**:  
   - **Update anomaly**: Changing a product’s price requires updating only one row in `products`, not multiple rows in `sales`.  
   - **Insert anomaly**: A new product can be added to `products` without requiring an immediate order record.  
   - **Delete anomaly**: Deleting an order does not remove the product or customer information, since they are stored independently.  

By structuring the schema in this way, FlexiMart ensures consistency, scalability, and efficient query performance while adhering to 3NF principles.

---

## 3. Sample Data Representation

Below are sample records for each table to illustrate the schema design:

### Customers
| customer_id | first_name | last_name | email                  | phone        | city     | registration_date |
|-------------|------------|-----------|------------------------|--------------|----------|-------------------|
| 101         | Arjun      | Mehta     | arjun.mehta@gmail.com  | +91-9876543210 | Mumbai   | 2023-05-12        |
| 102         | Priya      | Sharma    | priya.sharma@yahoo.com | +91-9123456789 | Delhi    | 2023-06-01        |

### Products
| product_id | product_name | category   | price  | stock_quantity |
|------------|--------------|------------|--------|----------------|
| 201        | Rice Bag 5kg | Grocery    | 350.00 | 120            |
| 202        | LED Bulb 9W  | Electronics| 120.00 | 500            |

### Orders
| order_id | customer_id | order_date  | total_amount | status   |
|----------|-------------|-------------|--------------|----------|
| 301      | 101         | 2023-07-15  | 470.00       | Shipped  |
| 302      | 102         | 2023-07-20  | 120.00       | Pending  |

### Order_Items
| order_id | product_id | quantity | unit_price | subtotal |
|----------|------------|----------|------------|----------|
| 301      | 201        | 1        | 350.00     | 350.00   |
| 301      | 202        | 1        | 120.00     | 120.00   |
| 302      | 202        | 1        | 120.00     | 120.00   |