# ⚙️ Execution Guide for FlexiMart Data Architecture Project

## 1. Base Directory Structure
Create the following folders in your root project directory:

bitsom_ba_2511026-fleximart-data-architecture/
│
├── README.md
├── .gitignore
│
├── data/                               # Raw input data
│   ├── customers_raw.csv
│   ├── products_raw.csv
│   └── sales_raw.csv
│
├── part1-database-etl/                 # Relational ETL pipeline
│   ├── README.md
│   ├── etl_pipeline.py
│   ├── schema_documentation.md
│   ├── business_queries.sql
│   ├── data_quality_report.txt
│   └── requirements.txt
│
├── part2-nosql/                        # MongoDB NoSQL analysis
│   ├── README.md
│   ├── nosql_analysis.md
│   ├── mongodb_operations.js
│   └── products_catalog.json
│
└── part3-datawarehouse/                # Data warehouse + OLAP
    ├── README.md
    ├── star_schema_design.md
    ├── warehouse_schema.sql
    ├── warehouse_data.sql
    └── analytics_queries.sql

---

## 2. Execution Sequence

### Step 1: Environment Setup
- Install Python 3.x and MySQL 8.0 (or PostgreSQL 14).
- Install MongoDB 6.0.
- Create and activate a virtual environment:
  - `python -m venv venv`
  - `source venv/bin/activate` (Linux/macOS)
  - `venv\Scripts\activate` (Windows)
- Install dependencies:
  - `pip install -r part1-database-etl/requirements.txt`

---

### Step 2: Relational Database (Part 1)
1. Create database:
   - `mysql -u root -p -e "CREATE DATABASE fleximart;"`
2. Run ETL pipeline:
   - `python part1-database-etl/etl_pipeline.py`
   - This loads cleaned data into `fleximart`.
3. Verify schema:
   - Check `schema_documentation.md` for table definitions.
4. Run business queries:
   - `mysql -u root -p fleximart < part1-database-etl/business_queries.sql`
5. Review data quality:
   - Open `data_quality_report.txt` to confirm transformations.

---

### Step 3: NoSQL Database (Part 2)
1. Start MongoDB service:
   - `mongod`
2. Load product catalog and run operations:
   - `mongosh < part2-nosql/mongodb_operations.js`
3. Review analysis:
   - Open `nosql_analysis.md` for insights on flexible schema and queries.

---

### Step 4: Data Warehouse (Part 3)
1. Create warehouse database:
   - `mysql -u root -p -e "CREATE DATABASE fleximart_dw;"`
2. Load schema:
   - `mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_schema.sql`
3. Insert sample data:
   - `mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_data.sql`
4. Run OLAP queries:
   - `mysql -u root -p fleximart_dw < part3-datawarehouse/analytics_queries.sql`
5. Review design:
   - Check `star_schema_design.md` for warehouse schema documentation.

---

## 3. Testing & Validation
- **Part 1:** Confirm tables are populated and queries return expected results.  
- **Part 2:** Verify MongoDB collections are created and queries run correctly.  
- **Part 3:** Ensure OLAP queries produce aggregated insights (e.g., sales by city, weekend spikes).  

---

## 4. Recommended Workflow Order
1. Setup environment and dependencies.  
2. Execute **Part 1 (ETL + relational queries)**.  
3. Execute **Part 2 (MongoDB operations)**.  
4. Execute **Part 3 (Data warehouse + OLAP queries)**.  
5. Validate outputs and document findings.  

---

✅ Following this sequence ensures smooth execution and testing of all scripts in the FlexiMart project.
