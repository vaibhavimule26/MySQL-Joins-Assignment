
-- Create database
CREATE DATABASE Customer;
USE Customer;

-- Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);

-- Insert customers data
INSERT INTO customers VALUES
(1, 'Rahul', 'Pune', 'rahul@gmail.com'),
(2, 'Amit', 'Mumbai', 'amit@gmail.com'),
(3, 'Priya', 'Delhi', 'priya@gmail.com'),
(4, 'Sneha', 'Nashik', 'sneha@gmail.com'),
(5, 'Karan', 'Pune', 'karan@gmail.com'),
(6, 'Neha', 'Nagpur', 'neha@gmail.com'),
(7, 'Rohit', 'Mumbai', 'rohit@gmail.com'),
(8, 'Pooja', 'Pune', 'pooja@gmail.com'),
(9, 'Akash', 'Delhi', 'akash@gmail.com'),
(10, 'Anjali', 'Nashik', 'anjali@gmail.com');

SELECT * FROM customers;


-- Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Insert products data
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Keyboard', 'Accessories', 1500),
(104, 'Mouse', 'Accessories', 800),
(105, 'Monitor', 'Electronics', 12000),
(106, 'Headphones', 'Accessories', 3000),
(107, 'Tablet', 'Electronics', 20000),
(108, 'Webcam', 'Accessories', 2500);

SELECT * FROM products;


-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    CONSTRAINT fk_orders_products
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- Insert orders data
INSERT INTO orders VALUES
(1001, 1, 101, '2026-11-01', 1),
(1002, 2, 102, '2026-11-02', 2),
(1003, 3, 103, '2026-11-03', 1),
(1004, 1, 104, '2026-11-04', 2),
(1005, 4, 105, '2026-11-05', 1),
(1006, 5, 106, '2026-11-06', 1),
(1007, 6, 101, '2026-11-07', 1),
(1008, 2, 107, '2026-11-08', 2),
(1009, 7, 102, '2026-11-09', 1),
(1010, 3, 104, '2026-11-10', 3),
(1011, 8, 103, '2026-11-11', 2),
(1012, 5, 105, '2026-11-12', 1),
(1013, 9, 106, '2026-11-13', 1),
(1014, 1, 102, '2026-11-14', 1),
(1015, 7, 101, '2026-11-15', 2);

SELECT * FROM orders;


-- Create employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    emp_age INT
);

-- Insert employees data
INSERT INTO employees VALUES
(1, 'Rahul', 25),
(2, 'Amit', 28),
(3, 'Priya', 25),
(4, 'Sneha', 30),
(5, 'Karan', 28),
(6, 'Neha', 24);

SELECT * FROM employees;



-- Q1
SELECT c.customer_name, o.order_id
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;


-- Q2
SELECT c.customer_name, c.city, o.order_id, o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- Q3
SELECT p.product_name, o.order_id
FROM products p
INNER JOIN orders o
ON p.product_id = o.product_id;

-- Q4
SELECT c.customer_name, p.product_name, o.quantity, p.price
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN products p
ON o.product_id = p.product_id;

-- Q5
SELECT c.customer_name, o.order_id, p.product_name,
       p.category, o.order_date
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN products p
ON o.product_id = p.product_id;

-- Q6
SELECT c.customer_id, c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- Q7
SELECT c.customer_name, c.city, o.order_date
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- Q8
SELECT p.product_id, p.product_name, o.order_id
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id;

-- Q9
SELECT c.customer_id, c.customer_name,
       COALESCE(SUM(o.quantity), 0) AS total_quantity
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Q10
SELECT c.customer_name, o.order_id, p.product_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LEFT JOIN products p
ON o.product_id = p.product_id;

-- Q11
SELECT o.order_id, c.customer_name
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

-- Q12
SELECT p.product_name, o.order_id
FROM orders o
RIGHT JOIN products p
ON o.product_id = p.product_id;

-- Q13
SELECT p.product_name, p.category, p.price, o.quantity
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id;

-- Q14
SELECT o.order_id, p.product_name, p.price
FROM products p
RIGHT JOIN orders o
ON p.product_id = o.product_id;

-- Q15
SELECT p.product_name, c.customer_name, o.order_id
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id
LEFT JOIN customers c
ON o.customer_id = c.customer_id;
