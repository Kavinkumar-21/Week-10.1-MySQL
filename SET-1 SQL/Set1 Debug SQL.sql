
-- 1.Creating Database and named as Assignment

CREATE DATABASE Assignment;
USE Assignment;

-- 2.creating employee table with columns
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    salary INT,
    department_id INT
);

-- 3.Inserting the values

INSERT INTO employees (employee_id, name, age, salary, department_id) VALUES
(1, 'John', 30, 60000, 101),
(2, 'Emily', 25, 48000, 102),
(3, 'Michael', 40, 75000, 103),
(4, 'Sara', 35, 56000, 101),
(5, 'David', 28, 49000, 102);

-- 4.Creating products table

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price INT
);

-- 5.Inserting values

INSERT INTO products (product_id, product_name, price) VALUES
(1, 'Laptop', 1000),
(2, 'Mobile', 500),
(3, 'Tablet', 300),
(4, 'Headphones', 100),
(5, 'Smartwatch', 200);

-- 6.Creating customer table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- 7.Inserting values
INSERT INTO customers (customer_id, customer_name) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Alice Johnson'),
(104, NULL),
(105, 'Robert Brown');

-- 8.Creating sales table

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    sale_date DATE
);

-- 9.Inserting values
INSERT INTO sales (sale_id, customer_id, amount, sale_date) VALUES
(1, 101, 4500.00, '2023-03-15'),
(2, 102, 5500.00, '2023-03-16'),
(3, 103, 7000.00, '2023-03-17'),
(4, 104, 3000.00, '2023-03-18'),
(5, 105, 6000.00, '2023-03-19');

-- 10.Creating department table

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- 11.Inserting values
INSERT INTO departments (department_id, department_name) VALUES
(101, 'HR'),
(102, 'Finance'),
(103, 'IT'),
(104, 'Marketing');

-- 12.Creating orders table

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_date DATE,
    order_amount INT
);
-- 13.Inserting values

INSERT INTO orders (order_id, customer_name, order_date, order_amount) VALUES
(1, 'John', '2023-05-01', 500),
(2, 'Emily', '2023-05-02', 700),
(3, 'Michael', '2023-05-03', 1200),
(4, 'Sara', '2023-05-04', 450),
(5, 'David', '2023-05-05', 900);

-- 14. Missing comma between column names
SELECT name, age FROM employees WHERE salary >= 50000;

-- 15. Using AND instead of OR for mutually exclusive conditions
SELECT * FROM orders WHERE order_date = '2023-05-01' OR order_date = '2023-05-02';

-- 16.Create index and select only required columns
CREATE INDEX idx_amount ON sales(amount);
SELECT amount, customer_id FROM sales WHERE amount > 5000;

-- 17.Use numeric value without quotes
SELECT * FROM products WHERE price = 100;

-- 18. Joining using the proper primary and foreign keys
SELECT e.name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- 19. Properly checking for non-null values
SELECT * FROM customers WHERE customer_name IS NOT NULL;

-- 20. Using GROUP BY for accurate aggregation
SELECT customer_id, SUM(amount) AS total_amount
FROM sales
GROUP BY customer_id;

-- 21. Select existing columns only
SELECT order_id, customer_name
FROM orders;



