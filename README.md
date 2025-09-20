# 🗄️ E-commerce Database (MySQL)

This project is a relational database schema for a simple **E-commerce system**.  
It models customers, products, orders, and payments in a structured way.

---

## 📂 Database Overview

The database is called **`ecommerce`**.  
It contains 5 main tables:

### 1. Customers
Holds information about people who use the store.  
Includes details like:
- First and last name
- Email (must be unique)
- Phone number

---

### 2. Products
Stores all the items available in the store.  
Each product has:
- Name
- Price
- Available stock

---

### 3. Orders
Represents purchases made by customers.  
Each order is linked to a single customer and records:
- Order date
- Order status (e.g., pending, completed)

---

### 4. Order Items
A junction table that connects **Orders** and **Products**.  
It records:
- Which products are in an order
- Quantity of each product
- Price at the time of the order

This allows an order to have multiple products.

---

### 5. Payments
Tracks payments for orders.  
Each payment includes:
- The order it belongs to
- Payment date
- Amount paid
- Payment method (e.g., card, cash)
- Status (e.g., pending, completed)

---

## 🔑 Relationships

- **One customer → Many orders**  
- **One order → Many products** (via order items)  
- **One product → Many orders** (via order items)  
- **One order → One payment**  

---

## 🚀 How to Use

1. Run the SQL script in MySQL to create the database and tables.  
2. Insert sample data (customers, products, orders, etc.).  
3. Query the tables to explore relationships.  

---

