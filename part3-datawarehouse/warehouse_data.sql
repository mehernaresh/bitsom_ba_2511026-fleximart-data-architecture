-- FlexiMart Data Warehouse Sample Data
-- Student ID: bitsom_ba_2511026
-- Name: Meher

-- Task 3.2: Star Schema Implementation
-- warehouse_data.sql
-- NOTE: Schema is provided separately in warehouse_schema.sql (use as-is)

-- ============================
-- Insert into dim_date (matching fact_sales dates)
-- ============================

INSERT INTO dim_date (date_key, full_date, day_of_week, day_of_month, month, month_name, quarter, year, is_weekend) VALUES
(20240106, '2024-01-06', 'Saturday', 6, 1, 'January', 'Q1', 2024, TRUE),
(20240107, '2024-01-07', 'Sunday', 7, 1, 'January', 'Q1', 2024, TRUE),
(20240108, '2024-01-08', 'Monday', 8, 1, 'January', 'Q1', 2024, FALSE),
(20240109, '2024-01-09', 'Tuesday', 9, 1, 'January', 'Q1', 2024, FALSE),
(20240110, '2024-01-10', 'Wednesday', 10, 1, 'January', 'Q1', 2024, FALSE),
(20240111, '2024-01-11', 'Thursday', 11, 1, 'January', 'Q1', 2024, FALSE),
(20240112, '2024-01-12', 'Friday', 12, 1, 'January', 'Q1', 2024, FALSE),
(20240113, '2024-01-13', 'Saturday', 13, 1, 'January', 'Q1', 2024, TRUE),
(20240114, '2024-01-14', 'Sunday', 14, 1, 'January', 'Q1', 2024, TRUE),
(20240115, '2024-01-15', 'Monday', 15, 1, 'January', 'Q1', 2024, FALSE),
(20240116, '2024-01-16', 'Tuesday', 16, 1, 'January', 'Q1', 2024, FALSE),
(20240117, '2024-01-17', 'Wednesday', 17, 1, 'January', 'Q1', 2024, FALSE),
(20240118, '2024-01-18', 'Thursday', 18, 1, 'January', 'Q1', 2024, FALSE),
(20240119, '2024-01-19', 'Friday', 19, 1, 'January', 'Q1', 2024, FALSE),
(20240120, '2024-01-20', 'Saturday', 20, 1, 'January', 'Q1', 2024, TRUE),
(20240121, '2024-01-21', 'Sunday', 21, 1, 'January', 'Q1', 2024, TRUE),
(20240122, '2024-01-22', 'Monday', 22, 1, 'January', 'Q1', 2024, FALSE),
(20240123, '2024-01-23', 'Tuesday', 23, 1, 'January', 'Q1', 2024, FALSE),
(20240124, '2024-01-24', 'Wednesday', 24, 1, 'January', 'Q1', 2024, FALSE),
(20240125, '2024-01-25', 'Thursday', 25, 1, 'January', 'Q1', 2024, FALSE),
(20240126, '2024-01-26', 'Friday', 26, 1, 'January', 'Q1', 2024, FALSE),
(20240127, '2024-01-27', 'Saturday', 27, 1, 'January', 'Q1', 2024, TRUE),
(20240128, '2024-01-28', 'Sunday', 28, 1, 'January', 'Q1', 2024, TRUE),
(20240129, '2024-01-29', 'Monday', 29, 1, 'January', 'Q1', 2024, FALSE),
(20240130, '2024-01-30', 'Tuesday', 30, 1, 'January', 'Q1', 2024, FALSE),
(20240131, '2024-01-31', 'Wednesday', 31, 1, 'January', 'Q1', 2024, FALSE),
(20240201, '2024-02-01', 'Thursday', 1, 2, 'February', 'Q1', 2024, FALSE),
(20240202, '2024-02-02', 'Friday', 2, 2, 'February', 'Q1', 2024, FALSE),
(20240203, '2024-02-03', 'Saturday', 3, 2, 'February', 'Q1', 2024, TRUE),
(20240204, '2024-02-04', 'Sunday', 4, 2, 'February', 'Q1', 2024, TRUE),
(20240205, '2024-02-05', 'Monday', 5, 2, 'February', 'Q1', 2024, FALSE),
(20240206, '2024-02-06', 'Tuesday', 6, 2, 'February', 'Q1', 2024, FALSE),
(20240207, '2024-02-07', 'Wednesday', 7, 2, 'February', 'Q1', 2024, FALSE),
(20240208, '2024-02-08', 'Thursday', 8, 2, 'February', 'Q1', 2024, FALSE),
(20240209, '2024-02-09', 'Friday', 9, 2, 'February', 'Q1', 2024, FALSE),
(20240210, '2024-02-10', 'Saturday', 10, 2, 'February', 'Q1', 2024, TRUE),
(20240211, '2024-02-11', 'Sunday', 11, 2, 'February', 'Q1', 2024, TRUE),
(20240212, '2024-02-12', 'Monday', 12, 2, 'February', 'Q1', 2024, FALSE),
(20240213, '2024-02-13', 'Tuesday', 13, 2, 'February', 'Q1', 2024, FALSE),
(20240214, '2024-02-14', 'Wednesday', 14, 2, 'February', 'Q1', 2024, FALSE),
(20240215, '2024-02-15', 'Thursday', 15, 2, 'February', 'Q1', 2024, FALSE);

-- ============================
-- Insert into dim_product (15 products across 3 categories)
-- ============================
INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('ELEC001', 'Samsung Galaxy S21', 'Electronics', 'Smartphones', 79999.00),
('ELEC002', 'Apple MacBook Pro 14"', 'Electronics', 'Laptops', 189999.00),
('ELEC003', 'Sony WH-1000XM5', 'Electronics', 'Audio', 29990.00),
('ELEC004', 'Dell 27" 4K Monitor', 'Electronics', 'Monitors', 32999.00),
('ELEC005', 'OnePlus Nord CE 3', 'Electronics', 'Smartphones', 26999.00),
('FASH001', 'Levi’s Slim Fit Jeans', 'Fashion', 'Clothing', 3499.00),
('FASH002', 'Nike Air Max 270', 'Fashion', 'Footwear', 12995.00),
('FASH003', 'Adidas Originals T-Shirt', 'Fashion', 'Clothing', 1499.00),
('FASH004', 'Puma RS-X Sneakers', 'Fashion', 'Footwear', 8999.00),
('FASH005', 'H&M Formal Shirt', 'Fashion', 'Clothing', 1999.00),
('GROC001', 'Basmati Rice 5kg', 'Grocery', 'Staples', 550.00),
('GROC002', 'Organic Milk 1L', 'Grocery', 'Dairy', 80.00),
('GROC003', 'Brown Bread', 'Grocery', 'Bakery', 40.00),
('GROC004', 'Olive Oil 1L', 'Grocery', 'Cooking Essentials', 650.00),
('GROC005', 'Green Tea Pack', 'Grocery', 'Beverages', 250.00);

-- ============================
-- Insert into dim_customer (12 customers across 4 cities)
-- ============================
INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001', 'John Doe', 'Mumbai', 'Maharashtra', 'Retail'),
('C002', 'Priya Sharma', 'Delhi', 'Delhi', 'Retail'),
('C003', 'Arjun Mehta', 'Bengaluru', 'Karnataka', 'Corporate'),
('C004', 'Sneha Patel', 'Ahmedabad', 'Gujarat', 'Retail'),
('C005', 'Ravi Kumar', 'Mumbai', 'Maharashtra', 'Corporate'),
('C006', 'Anita Singh', 'Delhi', 'Delhi', 'Retail'),
('C007', 'Karan Joshi', 'Bengaluru', 'Karnataka', 'Retail'),
('C008', 'Meera Iyer', 'Chennai', 'Tamil Nadu', 'Retail'),
('C009', 'Vikram Rao', 'Hyderabad', 'Telangana', 'Corporate'),
('C010', 'Neha Kapoor', 'Delhi', 'Delhi', 'Retail'),
('C011', 'Suresh Reddy', 'Hyderabad', 'Telangana', 'Retail'),
('C012', 'Pooja Nair', 'Mumbai', 'Maharashtra', 'Retail');

-- ============================
-- Insert into fact_sales (40 transactions, realistic patterns)
-- ============================

INSERT INTO fact_sales (date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount) VALUES
-- Week 1 (Jan 6–Jan 7 weekend spike)
(20240106, 1, 1, 2, 79999.00, 0, 159998.00),
(20240107, 2, 2, 1, 189999.00, 10000, 179999.00),

-- Week 2
(20240108, 6, 3, 3, 3499.00, 0, 10497.00),
(20240109, 11, 4, 2, 550.00, 0, 1100.00),
(20240110, 12, 5, 5, 80.00, 0, 400.00),
(20240111, 13, 6, 4, 40.00, 0, 160.00),
(20240112, 7, 7, 1, 12995.00, 500, 12495.00),
(20240113, 11, 8, 5, 550.00, 50, 2700.00), -- weekend bulk rice
(20240114, 3, 9, 1, 29990.00, 0, 29990.00), -- weekend headphones

-- Week 3
(20240115, 14, 10, 2, 650.00, 0, 1300.00),
(20240116, 8, 11, 2, 1499.00, 0, 2998.00),
(20240117, 9, 12, 1, 8999.00, 0, 8999.00),
(20240118, 5, 1, 1, 26999.00, 0, 26999.00),
(20240119, 10, 2, 2, 1999.00, 0, 3998.00),
(20240120, 7, 3, 2, 12995.00, 500, 25490.00), -- weekend sneakers
(20240121, 12, 4, 10, 80.00, 0, 800.00), -- weekend milk bulk

-- Week 4
(20240122, 15, 5, 3, 250.00, 0, 750.00),
(20240123, 6, 6, 1, 3499.00, 0, 3499.00),
(20240124, 13, 7, 2, 40.00, 0, 80.00),
(20240125, 4, 8, 1, 32999.00, 0, 32999.00),
(20240126, 9, 9, 1, 8999.00, 0, 8999.00),
(20240127, 5, 10, 1, 26999.00, 0, 26999.00), -- weekend smartphone
(20240128, 9, 11, 2, 8999.00, 0, 17998.00), -- weekend sneakers

-- Week 5
(20240129, 11, 12, 1, 550.00, 0, 550.00),
(20240130, 14, 1, 1, 650.00, 0, 650.00),
(20240131, 8, 2, 3, 1499.00, 0, 4497.00),
(20240201, 10, 3, 1, 1999.00, 0, 1999.00),
(20240202, 13, 4, 4, 40.00, 0, 160.00),
(20240203, 4, 5, 1, 32999.00, 0, 32999.00), -- weekend monitor
(20240204, 14, 6, 2, 650.00, 0, 1300.00), -- weekend olive oil

-- Week 6
(20240205, 15, 7, 2, 250.00, 0, 500.00),
(20240206, 6, 8, 1, 3499.00, 0, 3499.00),
(20240207, 12, 9, 3, 80.00, 0, 240.00),
(20240208, 7, 10, 1, 12995.00, 0, 12995.00),
(20240209, 11, 11, 2, 550.00, 0, 1100.00),
(20240210, 1, 12, 1, 79999.00, 0, 79999.00), -- weekend smartphone
(20240211, 2, 1, 1, 189999.00, 15000, 174999.00), -- weekend laptop

-- Week 7
(20240212, 3, 2, 1, 29990.00, 0, 29990.00),
(20240213, 8, 3, 2, 1499.00, 0, 2998.00),
(20240214, 10, 4, 1, 1999.00, 0, 1999.00),
(20240215, 15, 5, 3, 250.00, 0, 750.00);