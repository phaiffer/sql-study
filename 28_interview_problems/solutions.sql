-- Solutions for Interview Problems.

-- Exercise 1: second highest salary.
SELECT MAX(e.salary) AS second_highest_salary
FROM employees AS e
WHERE e.salary < (SELECT MAX(salary) FROM employees);

-- Exercise 2: nth highest salary. Replace 3 with the desired N.
WITH ranked_salaries AS (
    SELECT DISTINCT
        e.salary,
        DENSE_RANK() OVER (ORDER BY e.salary DESC) AS salary_rank
    FROM employees AS e
    WHERE e.salary IS NOT NULL
)
SELECT salary
FROM ranked_salaries
WHERE salary_rank = 3;

-- Exercise 3: customers without orders.
SELECT c.customer_id, c.customer_name
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Exercise 4: duplicate raw event IDs.
SELECT re.event_id, COUNT(*) AS duplicate_count
FROM raw_events AS re
GROUP BY re.event_id
HAVING COUNT(*) > 1;

-- Exercise 5: remove duplicate records conceptually with ROW_NUMBER.
WITH ranked_events AS (
    SELECT
        re.*,
        ROW_NUMBER() OVER (
            PARTITION BY re.event_id
            ORDER BY re.updated_at DESC, re.ingestion_timestamp DESC
        ) AS row_number
    FROM raw_events AS re
)
SELECT *
FROM ranked_events
WHERE row_number = 1;

-- Exercise 6 and 7: latest and earliest record per customer.
WITH ranked_transactions AS (
    SELECT
        t.*,
        ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp DESC) AS latest_rank,
        ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp ASC) AS earliest_rank
    FROM transactions AS t
)
SELECT * FROM ranked_transactions WHERE latest_rank = 1;

-- Earliest variant.
WITH ranked_transactions AS (
    SELECT
        t.*,
        ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp ASC) AS row_number
    FROM transactions AS t
)
SELECT * FROM ranked_transactions WHERE row_number = 1;

-- Exercise 8 and 9: top salaries or values per group.
WITH ranked_employees AS (
    SELECT
        e.*,
        DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS salary_rank
    FROM employees AS e
)
SELECT *
FROM ranked_employees
WHERE salary_rank <= 3;

-- Exercise 10-12: running total, moving average, cumulative count.
SELECT
    t.customer_id,
    t.transaction_timestamp,
    t.amount,
    SUM(t.amount) OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp) AS running_total,
    AVG(t.amount) OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_average,
    COUNT(*) OVER (PARTITION BY t.customer_id ORDER BY t.transaction_timestamp) AS cumulative_count
FROM transactions AS t;

-- Exercise 13: month-over-month growth. PostgreSQL DATE_TRUNC shown; SQLite uses strftime('%Y-%m', date).
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', sale_date) AS sale_month,
        SUM(revenue) AS revenue
    FROM sales
    GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT
    sale_month,
    revenue,
    revenue - LAG(revenue) OVER (ORDER BY sale_month) AS revenue_change
FROM monthly_revenue;

-- Exercise 14 and 15 are covered by first/latest transaction patterns above.

-- Exercise 16: consecutive activity days concept with LAG.
SELECT
    t.customer_id,
    DATE(t.transaction_timestamp) AS activity_date,
    LAG(DATE(t.transaction_timestamp)) OVER (
        PARTITION BY t.customer_id
        ORDER BY DATE(t.transaction_timestamp)
    ) AS previous_activity_date
FROM transactions AS t;

-- Exercise 17: employees earning above department average.
SELECT
    e.employee_id,
    e.employee_name,
    e.department_id,
    e.salary
FROM employees AS e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees AS e2
    WHERE e2.department_id = e.department_id
);

-- Exercise 18: products with no sales.
SELECT p.product_id, p.product_name
FROM products AS p
LEFT JOIN sales AS s ON s.product_id = p.product_id
WHERE s.sale_id IS NULL;

-- Exercise 19: customers with multiple purchases.
SELECT o.customer_id, COUNT(*) AS purchase_count
FROM orders AS o
WHERE o.status = 'paid'
GROUP BY o.customer_id
HAVING COUNT(*) > 1;

-- Exercise 20: highest order by customer.
WITH ranked_orders AS (
    SELECT
        o.*,
        ROW_NUMBER() OVER (PARTITION BY o.customer_id ORDER BY o.amount DESC, o.order_id) AS row_number
    FROM orders AS o
)
SELECT * FROM ranked_orders WHERE row_number = 1;

-- Exercise 21: percentage of total.
SELECT
    s.product_id,
    SUM(s.revenue) AS product_revenue,
    SUM(s.revenue) / NULLIF(SUM(SUM(s.revenue)) OVER (), 0) AS percentage_of_total
FROM sales AS s
GROUP BY s.product_id;

-- Exercise 22: rank customers by revenue.
SELECT
    o.customer_id,
    SUM(o.amount) AS revenue,
    DENSE_RANK() OVER (ORDER BY SUM(o.amount) DESC) AS revenue_rank
FROM orders AS o
WHERE o.status = 'paid'
GROUP BY o.customer_id;

-- Topic-specific block
-- Strategy: Solve classic SQL interview patterns with windows and joins.
WITH ranked AS (SELECT e.*, DENSE_RANK() OVER (ORDER BY e.salary DESC) AS salary_rank FROM employees AS e) SELECT * FROM ranked WHERE salary_rank = 2;
