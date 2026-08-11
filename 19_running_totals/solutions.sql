-- Solutions for Running Totals.

-- Exercise 1: filter by category with WHERE.
SELECT
    c.customer_id,
    c.customer_name,
    c.country
FROM customers AS c
WHERE c.country = 'BR'
ORDER BY c.customer_id;

-- Exercise 2: aggregate paid amount by customer.
SELECT
    o.customer_id,
    SUM(o.amount) AS paid_amount
FROM orders AS o
WHERE o.status = 'paid'
GROUP BY o.customer_id
ORDER BY o.customer_id;

-- Exercise 3A: anti join with LEFT JOIN.
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- Exercise 3B: NOT EXISTS alternative, often robust for anti-joins.
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.customer_id;

-- Exercise 4: ROW_NUMBER picks one deterministic latest row per key.
WITH ranked_events AS (
    SELECT
        re.*,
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
    updated_at,
    ingestion_timestamp
FROM ranked_events
WHERE row_number = 1
ORDER BY event_id;

-- Exercise 5: top N per group. Snowflake could use QUALIFY instead of the outer WHERE.
WITH product_revenue AS (
    SELECT
        p.category,
        p.product_id,
        p.product_name,
        SUM(s.revenue) AS total_revenue
    FROM products AS p
    JOIN sales AS s
        ON s.product_id = p.product_id
    GROUP BY
        p.category,
        p.product_id,
        p.product_name
),
ranked_products AS (
    SELECT
        product_revenue.*,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM product_revenue
)
SELECT
    category,
    product_id,
    product_name,
    total_revenue,
    revenue_rank
FROM ranked_products
WHERE revenue_rank <= 2
ORDER BY category, revenue_rank, product_id;

-- Topic-specific block
-- Strategy: Calculate cumulative metrics with an ordered window.
SELECT t.customer_id, t.transaction_timestamp, SUM(t.amount) OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total FROM transactions AS t;
