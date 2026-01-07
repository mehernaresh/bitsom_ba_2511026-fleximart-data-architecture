# FlexiMart Data Warehouse: Star Schema Design

**Student ID:** bitsom_ba_2511026  
**Name:** Meher  

# Task 3.1 – Star Schema Design Documentation

## Section 1: Schema Overview

The FlexiMart star schema is designed around a central **fact table** called `fact_sales`, which records sales transactions at the line‑item level. Each row represents one product sold in a specific order. The fact table contains numeric measures such as `quantity_sold`, `unit_price`, `discount_amount`, and `total_amount`. It also includes foreign keys linking to dimension tables.

- **Fact Table: fact_sales**
  - Grain: One row per product per order line item
  - Measures: quantity_sold, unit_price, discount_amount, total_amount
  - Foreign Keys: date_key, product_key, customer_key

- **Dimension Table: dim_date**
  - Attributes: date_key (PK), full_date, day_of_week, month, month_name, quarter, year, is_weekend

- **Dimension Table: dim_product**
  - Attributes: product_key (PK), product_name, category, subcategory, brand, specifications

- **Dimension Table: dim_customer**
  - Attributes: customer_key (PK), customer_name, email, phone, city, state, country, registration_date

This structure ensures that all analysis is centered on sales facts, with descriptive attributes provided by the dimensions.

---

## Section 2: Design Decisions (≈150 words)

The chosen granularity for the fact table is the **transaction line‑item level**, meaning each row corresponds to a single product sold in an order. This level of detail allows analysts to perform highly flexible queries, such as examining sales by product, by customer, or by date, while still supporting aggregation to higher levels like monthly revenue or category performance.  

Surrogate keys are used instead of natural keys because they provide consistency, uniqueness, and independence from source system changes. For example, customer IDs or product codes may change in operational systems, but surrogate keys remain stable in the warehouse. They also improve query performance and simplify joins.  

This design supports **drill‑down and roll‑up operations** by enabling analysts to move between levels of detail. For instance, sales can be rolled up from daily to monthly totals using `dim_date`, or drilled down from category to individual product using `dim_product`. This flexibility is essential for OLAP analysis and business intelligence reporting.

---

## Section 3: Sample Data Flow

**Source Transaction:**  
Order #101, Customer "John Doe", Product "Laptop", Qty: 2, Price: 50,000  

**Becomes in Data Warehouse:**  
- **fact_sales**:  
  `{ date_key: 20240115, product_key: 5, customer_key: 12, quantity_sold: 2, unit_price: 50000, total_amount: 100000 }`  

- **dim_date**:  
  `{ date_key: 20240115, full_date: '2024-01-15', month: 1, quarter: 'Q1', year: 2024, day_of_week: 'Monday', is_weekend: false }`  

- **dim_product**:  
  `{ product_key: 5, product_name: 'Laptop', category: 'Electronics', subcategory: 'Computers', brand: 'Dell' }`  

- **dim_customer**:  
  `{ customer_key: 12, customer_name: 'John Doe', city: 'Mumbai', state: 'Maharashtra', country: 'India', registration_date: '2023-06-01' }`  

This example illustrates how a single transaction is decomposed into fact and dimension records, enabling efficient analysis in the star schema.
