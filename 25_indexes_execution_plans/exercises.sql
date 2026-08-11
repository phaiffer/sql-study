-- Exercises for Indexes and Execution Plans.
-- Do not write solutions in this file. Use solutions.sql after trying.

-- Exercise 1
-- Table: customers(customer_id, customer_name, country, created_at)
-- Task: return all customers from Brazil ordered by customer_id.

-- Exercise 2
-- Table: orders(order_id, customer_id, order_date, amount, status)
-- Task: calculate total paid order amount by customer.
-- Expected concept: one row per customer_id.

-- Exercise 3
-- Tables: customers, orders
-- Task: find customers with no orders.
-- Expected concept: anti join using LEFT JOIN or NOT EXISTS.

-- Exercise 4
-- Table: raw_events(event_id, customer_id, event_type, updated_at, ingestion_timestamp)
-- Task: keep the latest row per event_id using a deterministic tie-breaker.

-- Exercise 5
-- Table: sales(sale_id, product_id, customer_id, sale_date, quantity, revenue)
-- Task: return the top 2 products by revenue within each category after joining products.

-- Topic-specific block
-- Exercise topic-specific: Inspect a filtered lookup with EXPLAIN in PostgreSQL.
-- Expected concept: write a readable query and explain the grain, edge cases, and dialect notes.
