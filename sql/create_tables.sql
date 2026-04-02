"""Создаем таблицы"""
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    signup_date DATE
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount NUMERIC,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, '2026-01-10'),
(2, '2026-01-15'),
(3, '2026-02-01');
