# 🛒 Mini E-Commerce Order System – Database Design (ERD & PostgreSQL)

A beginner-level relational database design project for an online store using PostgreSQL. This project covers Entity-Relationship Diagram (ERD) modeling, table constraints, foreign key relationships, sample data seeding, and analytical SQL queries.

## Entity-Relationship Diagram (ERD)

![E-Commerce Database ERD](./order-system-db/erd.png)

<!-- <img width="2050" height="1100" alt="erd" src="https://github.com/user-attachments/assets/09b7e35e-3ccc-4eee-b07b-3fc50f61c298" /> -->

> **Note:** Make sure your exported diagram image is saved as `erd.png` inside this folder so it renders above.

---

## Database Schema Overview

| Table Name    | Purpose                                    | Key Columns & Constraints                                                                 |
| :------------ | :----------------------------------------- | :---------------------------------------------------------------------------------------- |
| `customers`   | Stores registered customer accounts        | `customer_id` (PK), `email` (UNIQUE), `phone` (UNIQUE), `account_status`                  |
| `products`    | Stores product catalog and inventory       | `product_id` (PK), `unit_price` (> 0), `stock_quantity` (>= 0), `product_status`          |
| `orders`      | Tracks customer orders and delivery status | `order_id` (PK), `customer_id` (FK), `total_amount`, `order_status`                       |
| `order_items` | Junction table linking orders and products | `order_item_id` (PK), `order_id` (FK), `product_id` (FK), `quantity`, `price_at_purchase` |

---

## Relationships

- **One-to-Many (`customers` → `orders`):** One customer can place multiple orders (`ON DELETE CASCADE`).
- **One-to-Many (`orders` → `order_items`):** One order can contain multiple line items (`ON DELETE CASCADE`).
- **Many-to-One (`order_items` → `products`):** Many order items can reference the same product (`ON DELETE RESTRICT`).
- **Many-to-Many (`orders` ↔ `products`):** Resolved through the `order_items` junction table with a `UNIQUE (order_id, product_id)` constraint.

---

## Folder Contents

```text
ecommerce-db/
├── README.md       # Project documentation and ERD overview
├── order-system-db/
│   ├── erd.png         # Visual Entity-Relationship Diagram
│   ├── schema.sql      # DDL script to create tables, keys, and constraints
│   ├── seed.sql        # Sample dataset for testing
│   └── queries.sql     # Practice queries (JOINs, filters, and aggregations)
├── notes/
│   └── cheat-sheet.md
```
