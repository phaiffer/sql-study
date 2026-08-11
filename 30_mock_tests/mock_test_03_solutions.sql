-- Data Engineer mock test reference solutions.

-- Question 1
SELECT customer_id, customer_name
FROM customers
WHERE country = 'BR';

-- Question 2
SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >= 1;

-- Question 3
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Question 4
SELECT
    order_id,
    CASE WHEN amount >= 100 THEN 'high' ELSE 'standard' END AS amount_bucket
FROM orders;

-- Question 5
WITH ranked_events AS (
    SELECT
        raw_events.*,
        ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY updated_at DESC, ingestion_timestamp DESC) AS row_number
    FROM raw_events
)
SELECT *
FROM ranked_events
WHERE row_number = 1;

-- Question 6
SELECT
    customer_id,
    transaction_timestamp,
    SUM(amount) OVER (PARTITION BY customer_id ORDER BY transaction_timestamp) AS running_total
FROM transactions;
