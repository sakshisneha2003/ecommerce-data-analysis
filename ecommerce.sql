DROP DATABASE IF EXISTS ecommerce;

CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (name, city) VALUES
('Amit', 'Delhi'),
('Sneha', 'Mumbai'),
('Rahul', 'Bangalore'),
('Priya', 'Delhi'),
('Karan', 'Kolkata');
select*from orders;
INSERT INTO orders (customer_id, product, category, price, quantity, order_date) VALUES
(1, 'Laptop', 'Electronics', 60000, 1, '2025-08-01'),
(2, 'Mobile', 'Electronics', 20000, 2, '2025-08-05'),
(3, 'Shoes', 'Fashion', 2500, 3, '2025-08-07'),
(4, 'Watch', 'Fashion', 4000, 1, '2025-08-09'),
(5, 'Headphones', 'Accessories', 1500, 4, '2025-08-10'),
(1, 'Mobile', 'Electronics', 20000, 1, '2025-08-12'),
(2, 'Shoes', 'Fashion', 2500, 2, '2025-08-13'),
(3, 'Laptop', 'Electronics', 60000, 1, '2025-08-15'),
(4, 'Headphones', 'Accessories', 1500, 2, '2025-08-17'),
(5, 'Shoes', 'Fashion', 2500, 1, '2025-08-20');
