-- Sample data includes NULLs, duplicates, ties, late events, customers without orders, and multiple countries.

INSERT INTO customers (customer_id, customer_name, country, created_at) VALUES
(1, 'Ana Silva', 'BR', '2024-01-01 10:00:00'),
(2, 'Bob Smith', 'US', '2024-01-03 09:30:00'),
(3, 'Carla Gomez', 'MX', '2024-01-05 12:00:00'),
(4, 'Diego Souza', 'BR', '2024-02-01 08:00:00'),
(5, 'Emma Brown', NULL, '2024-02-10 14:00:00'),
(6, 'Frank Stone', 'US', '2024-03-01 11:00:00');

INSERT INTO orders (order_id, customer_id, order_date, amount, status) VALUES
(101, 1, '2024-01-10', 120.00, 'paid'),
(102, 1, '2024-01-15', 80.00, 'paid'),
(103, 2, '2024-01-20', 200.00, 'cancelled'),
(104, 2, '2024-02-01', 200.00, 'paid'),
(105, 3, '2024-02-05', NULL, 'pending'),
(106, 4, '2024-03-02', 50.00, 'paid');

INSERT INTO departments (department_id, department_name) VALUES
(10, 'Engineering'),
(20, 'Analytics'),
(30, 'Operations');

INSERT INTO employees (employee_id, employee_name, department_id, salary, hired_at) VALUES
(1, 'Lia', 10, 90000, '2022-01-01'),
(2, 'Noah', 10, 90000, '2022-02-01'),
(3, 'Mia', 10, 75000, '2023-01-01'),
(4, 'Leo', 20, 85000, '2021-06-01'),
(5, 'Ivy', 20, 70000, '2022-08-01'),
(6, 'Kai', 30, NULL, '2024-01-01');

INSERT INTO transactions (transaction_id, customer_id, transaction_timestamp, amount, transaction_type) VALUES
(1001, 1, '2024-01-10 10:00:00', 120.00, 'purchase'),
(1002, 1, '2024-01-15 11:00:00', 80.00, 'purchase'),
(1003, 2, '2024-02-01 09:00:00', 200.00, 'purchase'),
(1004, 2, '2024-02-03 09:00:00', -20.00, 'refund'),
(1005, 4, '2024-03-02 16:00:00', 50.00, 'purchase');

INSERT INTO raw_events (event_id, customer_id, event_type, event_timestamp, updated_at, ingestion_timestamp, source_system) VALUES
('evt-1', 1, 'signup', '2024-01-01 10:00:00', '2024-01-01 10:05:00', '2024-01-01 10:06:00', 'web'),
('evt-2', 1, 'purchase', '2024-01-10 10:00:00', '2024-01-10 10:01:00', '2024-01-10 10:05:00', 'web'),
('evt-2', 1, 'purchase', '2024-01-10 10:00:00', '2024-01-10 10:03:00', '2024-01-10 10:07:00', 'web'),
('evt-3', 2, 'purchase', '2024-02-01 09:00:00', '2024-02-01 09:01:00', '2024-02-03 12:00:00', 'mobile'),
('evt-4', NULL, 'click', '2024-02-10 12:00:00', '2024-02-10 12:01:00', '2024-02-10 12:02:00', 'web'),
('evt-5', 99, 'purchase', '2024-03-05 09:00:00', '2024-03-05 09:01:00', '2024-03-05 09:02:00', 'partner');

INSERT INTO products (product_id, product_name, category) VALUES
(201, 'Laptop', 'electronics'),
(202, 'Keyboard', 'electronics'),
(203, 'Chair', 'furniture'),
(204, 'Desk', 'furniture'),
(205, 'Notebook', 'office');

INSERT INTO sales (sale_id, product_id, customer_id, sale_date, quantity, revenue) VALUES
(301, 201, 1, '2024-01-10', 1, 1200.00),
(302, 202, 1, '2024-01-11', 2, 200.00),
(303, 203, 2, '2024-02-01', 1, 300.00),
(304, 204, 3, '2024-02-05', 1, 300.00),
(305, 202, 4, '2024-03-02', 1, 100.00),
(306, 999, 4, '2024-03-03', 1, 50.00);
