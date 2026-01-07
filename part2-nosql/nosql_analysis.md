# NoSQL Analysis Report

**Student ID:** bitsom_ba_2511026  
**Name:** Meher  

---
# Task 2.1 – NoSQL Justification Report

## Section A: Limitations of RDBMS 

Relational databases like MySQL are highly structured and rely on fixed schemas, which makes them less suitable for product catalogs with diverse attributes. For example, laptops may require fields such as RAM, processor type, and storage capacity, while shoes need size, color, and material. In a relational model, accommodating these differences often requires either creating multiple specialized tables or adding many nullable columns, both of which lead to inefficiency and complexity. Frequent schema changes are another challenge: whenever a new product type is introduced, the database schema must be altered, which can disrupt applications and require costly migrations. Additionally, storing customer reviews as nested data is cumbersome in RDBMS. Reviews typically include text, ratings, timestamps, and possibly replies, which in SQL must be modeled as separate tables with foreign keys. This results in multiple joins to retrieve a product with its reviews, increasing query complexity and reducing performance for read‑heavy workloads.

## Section B: NoSQL Benefits 

MongoDB, a document‑oriented NoSQL database, addresses these limitations through its flexible schema design. Each product can be represented as a JSON document, allowing attributes to vary naturally between product types. For instance, a laptop document can include RAM and processor fields, while a shoe document can include size and color, without requiring schema changes or null columns. This flexibility supports rapid iteration and expansion of the product catalog. MongoDB also supports embedded documents, which means customer reviews can be stored directly inside the product document as an array of subdocuments. This design enables fast retrieval of a product along with all its reviews in a single query, eliminating the need for complex joins. Furthermore, MongoDB offers horizontal scalability through sharding, allowing the database to distribute data across multiple servers. This ensures that as FlexiMart’s catalog and customer base grow, the system can handle increased query loads and large volumes of data efficiently.

## Section C: Trade‑offs 

While MongoDB provides flexibility and scalability, it introduces certain trade‑offs compared to MySQL. First, data redundancy is common: product details may be duplicated across multiple documents, making updates more complex. For example, if a product’s price changes, every embedded instance must be updated, which risks inconsistency. Second, MongoDB does not enforce strict relational constraints like foreign keys, so maintaining referential integrity relies on application logic. This can increase development complexity and the chance of errors. In contrast, MySQL’s structured schema and ACID compliance provide stronger guarantees for transactional consistency, which may be critical for financial operations.

## Conclusion: RDBMS vs NoSQL Comparison

| Aspect                | Relational Database (MySQL)                                | NoSQL Database (MongoDB)                                  |
|-----------------------|-------------------------------------------------------------|-----------------------------------------------------------|
| **Schema Flexibility**| Rigid, predefined schema; altering requires migrations      | Flexible, schema‑less; documents can vary in structure     |
| **Data Modeling**     | Normalized tables with foreign keys                         | Denormalized JSON documents with embedded subdocuments     |
| **Handling Diversity**| Difficult to store products with varying attributes         | Each product can have unique fields without schema changes |
| **Nested Data**       | Requires separate tables and joins for reviews              | Reviews can be embedded directly inside product documents  |
| **Scalability**       | Vertical scaling (limited by single server capacity)        | Horizontal scaling via sharding across multiple servers    |
| **Consistency**       | Strong ACID compliance and referential integrity            | Eventual consistency; application must enforce constraints |
| **Performance**       | Joins can slow down read‑heavy queries                      | Faster reads for complex objects (e.g., product + reviews) |
| **Update Operations** | Centralized updates; one row change propagates everywhere   | Redundant data may require multiple updates across documents |

---

This table highlights the trade‑offs: MySQL excels at consistency and structured transactions, while MongoDB offers flexibility, speed, and scalability for diverse product catalogs. The choice depends on whether FlexiMart prioritizes strict relational integrity or agile, performance‑oriented data handling.
