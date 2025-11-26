CREATE DATABASE IF NOT EXISTS ecommerce;

USE ecommerce;

CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (name, email, address) VALUES
('Alice', 'alice@example.com', '123 Main St'),
('Bob', 'bob@example.com', '456 Park Ave'),
('Charlie', 'charlie@example.com', '789 Oak Rd');

INSERT INTO products (name, price, description) VALUES
('Product A', 25.00, 'Description for Product A'),
('Product B', 35.00, 'Description for Product B'),
('Product C', 40.00, 'Description for Product C'),
('Product D', 60.00, 'Description for Product D');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 60.00),
(2, CURDATE() - INTERVAL 5 DAY, 120.00),
(1, CURDATE() - INTERVAL 40 DAY, 45.00),
(3, CURDATE() - INTERVAL 2 DAY, 200.00);

SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

UPDATE products
SET price = 45.00
WHERE name = 'Product C';

ALTER TABLE products
ADD COLUMN discount DECIMAL(5,2) DEFAULT 0;

SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT DEFAULT 1,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 25.00),
(1, 2, 1, 35.00),
(2, 3, 3, 40.00),
(4, 4, 2, 60.00);

SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

SELECT c.name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

SELECT *
FROM orders
WHERE total_amount > 150;

SELECT AVG(total_amount) AS average_order_total
FROM orders;
