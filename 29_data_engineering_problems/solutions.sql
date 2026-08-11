-- Solutions for Data Engineering Problems.

-- Exercises 1, 2, 13, 14, 15, 16: deduplicate and classify staged records.
WITH latest_raw_events AS (
    SELECT
        re.*,
        ROW_NUMBER() OVER (
            PARTITION BY re.event_id
            ORDER BY re.updated_at DESC, re.ingestion_timestamp DESC
        ) AS row_number
    FROM raw_events AS re
    WHERE re.updated_at > '2024-01-01 00:00:00'
)
SELECT
    event_id,
    customer_id,
    event_type,
    updated_at,
    CASE
        WHEN customer_id IS NULL THEN 'invalid'
        WHEN updated_at >= '2024-03-01 00:00:00' THEN 'incremental_candidate'
        ELSE 'historical_candidate'
    END AS load_classification
FROM latest_raw_events
WHERE row_number = 1;

-- Exercise 3: row-count reconciliation.
SELECT
    'raw_events' AS dataset_name,
    COUNT(*) AS row_count
FROM raw_events
UNION ALL
SELECT
    'deduplicated_raw_events' AS dataset_name,
    COUNT(DISTINCT event_id) AS row_count
FROM raw_events;

-- Exercise 4: source vs target aggregate validation.
SELECT
    o.customer_id,
    SUM(o.amount) AS order_amount,
    SUM(t.amount) AS transaction_amount
FROM orders AS o
LEFT JOIN transactions AS t
    ON t.customer_id = o.customer_id
WHERE o.status = 'paid'
GROUP BY o.customer_id;

-- Exercise 5 and 23: orphan foreign keys / unmatched dimension keys.
SELECT s.sale_id, s.product_id
FROM sales AS s
LEFT JOIN products AS p
    ON p.product_id = s.product_id
WHERE p.product_id IS NULL;

-- Exercise 6 and 7: missing mandatory fields and duplicate business keys.
SELECT event_id, COUNT(*) AS row_count
FROM raw_events
GROUP BY event_id
HAVING COUNT(*) > 1
UNION ALL
SELECT 'missing_customer_id' AS event_id, COUNT(*) AS row_count
FROM raw_events
WHERE customer_id IS NULL;

-- Exercise 8, 11, 12, 21: daily ingestion metrics and abnormal changes.
WITH daily_metrics AS (
    SELECT
        DATE(ingestion_timestamp) AS ingestion_date,
        COUNT(*) AS ingested_rows,
        COUNT(DISTINCT event_id) AS distinct_events
    FROM raw_events
    GROUP BY DATE(ingestion_timestamp)
)
SELECT
    ingestion_date,
    ingested_rows,
    distinct_events,
    ingested_rows - LAG(ingested_rows) OVER (ORDER BY ingestion_date) AS row_count_change
FROM daily_metrics;

-- Exercise 9 and 10: aggregate transactions and revenue.
SELECT
    c.country,
    t.customer_id,
    SUM(t.amount) AS total_amount
FROM transactions AS t
JOIN customers AS c
    ON c.customer_id = t.customer_id
GROUP BY c.country, t.customer_id;

-- Exercise 17: MERGE concept. PostgreSQL uses INSERT ... ON CONFLICT; Snowflake/SQL Server support MERGE.
-- MERGE INTO final_events AS target
-- USING staged_events AS source
-- ON target.event_id = source.event_id
-- WHEN MATCHED THEN UPDATE SET updated_at = source.updated_at
-- WHEN NOT MATCHED THEN INSERT (...);

-- Exercise 18: SCD Type 2 history concept.
SELECT
    customer_id,
    customer_name,
    country,
    created_at AS effective_from,
    CAST(NULL AS TIMESTAMP) AS effective_to,
    1 AS is_current
FROM customers;

-- Exercise 19 and 20: gaps and previous values.
SELECT
    t.customer_id,
    t.transaction_timestamp,
    LAG(t.transaction_timestamp) OVER (
        PARTITION BY t.customer_id
        ORDER BY t.transaction_timestamp
    ) AS previous_transaction_timestamp,
    t.amount - LAG(t.amount) OVER (
        PARTITION BY t.customer_id
        ORDER BY t.transaction_timestamp
    ) AS amount_change
FROM transactions AS t;

-- Exercise 22 and 24: clean analytical dataset with multiple CTEs.
WITH clean_sales AS (
    SELECT
        s.sale_id,
        s.product_id,
        s.customer_id,
        s.sale_date,
        COALESCE(s.quantity, 0) AS quantity,
        COALESCE(s.revenue, 0) AS revenue
    FROM sales AS s
),
enriched_sales AS (
    SELECT
        cs.*,
        p.category,
        c.country
    FROM clean_sales AS cs
    LEFT JOIN products AS p ON p.product_id = cs.product_id
    LEFT JOIN customers AS c ON c.customer_id = cs.customer_id
)
SELECT
    country,
    category,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue
FROM enriched_sales
GROUP BY country, category;

-- Topic-specific block
-- Strategy: Prepare deduplicated staged events from raw ingestion.
WITH ranked AS (SELECT re.*, ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY updated_at DESC, ingestion_timestamp DESC) AS row_number FROM raw_events AS re) SELECT * FROM ranked WHERE row_number = 1;
