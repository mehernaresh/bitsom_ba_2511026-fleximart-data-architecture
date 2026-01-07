// FlexiMart MongoDB Operations
// Student ID: bitsom_ba_2511026
// Name: Meher

// Task 2.2 – MongoDB Implementation
// mongodb_operations.js

// -----------------------------
// Operation 1: Load Data 
// -----------------------------
// Import the provided JSON file into collection 'products'
// Run this in terminal (not inside JS):
// mongoimport --db fleximart --collection products --file products_catalog.json --jsonArray

// -----------------------------
// Operation 2: Basic Query 
// -----------------------------
// Find all products in "Electronics" category with price less than 50000
// Return only: name, price, stock

db.products.find(
  { category: "Electronics", price: { $lt: 50000 } },
  { name: 1, price: 1, stock: 1, _id: 0 }
);

// -----------------------------
// Operation 3: Review Analysis 
// -----------------------------
// Find all products that have average rating >= 4.0
// Use aggregation to calculate average from reviews array

db.products.aggregate([
  { $unwind: "$reviews" },
  {
    $group: {
      _id: "$product_id",
      name: { $first: "$name" },
      avg_rating: { $avg: "$reviews.rating" }
    }
  },
  { $match: { avg_rating: { $gte: 4.0 } } },
  { $project: { _id: 0, product_id: "$_id", name: 1, avg_rating: 1 } }
]);

// -----------------------------
// Operation 4: Update Operation 
// -----------------------------
// Add a new review to product "ELEC001"

db.products.updateOne(
  { product_id: "ELEC001" },
  {
    $push: {
      reviews: {
        user_id: "U999",
        username: "Anonymous",
        rating: 4,
        comment: "Good value",
        date: new Date()
      }
    }
  }
);

// -----------------------------
// Operation 5: Complex Aggregation (3 marks)
// -----------------------------
// Calculate average price by category
// Return: category, avg_price, product_count
// Sort by avg_price descending

db.products.aggregate([
  {
    $group: {
      _id: "$category",
      avg_price: { $avg: "$price" },
      product_count: { $sum: 1 }
    }
  },
  { $project: { _id: 0, category: "$_id", avg_price: 1, product_count: 1 } },
  { $sort: { avg_price: -1 } }
]);
