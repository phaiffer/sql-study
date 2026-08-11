-- Examples for Running Totals.
-- These queries use the reusable dataset in ../datasets.

-- 1. Simple selection with clear aliases.
SELECT
    c.customer_id,
    c.customer_name,
    c.country
FROM customers AS c
ORDER BY c.customer_id;

-- 2. Aggregation by customer, common in Data Engineering interviews.
SELECT
    o.customer_id,
    COUNT(*) AS order_count,
    SUM(o.amount) AS total_amount
FROM orders AS o
GROUP BY o.customer_id
HAVING SUM(o.amount) > 0
ORDER BY total_amount DESC;

-- 3. LEFT JOIN to preserve customers even when they have no orders.
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY c.customer_id;

-- 4. Window function for latest raw event per event_id.
WITH ranked_events AS (
    SELECT
        re.event_id,
        re.customer_id,
        re.event_type,
        re.updated_at,
        ROW_NUMBER() OVER (
            PARTITION BY re.event_id
            ORDER BY re.updated_at DESC, re.ingestion_timestamp DESC
        ) AS row_number
    FROM raw_events AS re
)
SELECT
    event_id,
    customer_id,
    event_type,
    updated_at
FROM ranked_events
WHERE row_number = 1
ORDER BY event_id;

-- Topic-specific block
-- Calculate cumulative metrics with an ordered window.
SELECT t.customer_id, t.transaction_timestamp, SUM(t.amount) OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total FROM transactions AS t;
