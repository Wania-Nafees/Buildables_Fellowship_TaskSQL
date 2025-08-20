DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
-- Customers table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

-- Categories table
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100)
);

-- Products table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT REFERENCES categories(category_id),
    price DECIMAL(10,2)
);

-- Orders table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount DECIMAL(10,2)
);

-- Order Details table
CREATE TABLE order_details (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(5,2)
);
-- Customers
INSERT INTO customers (name, city, registration_date) VALUES
('Alice Johnson', 'Lahore', '2025-08-01'),
('Bob Smith', 'Karachi', '2025-08-02'),
('Charlie Brown', 'London', '2025-08-03');

-- Categories
INSERT INTO categories (category_name) VALUES
('Beverages'), ('Snacks'), ('Stationery');

-- Products
INSERT INTO products (product_name, category_id, price) VALUES
('Tea', 1, 2.50),
('Chips', 2, 1.20),
('Notebook', 3, 3.00);

-- Orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-08-01', 5.00),
(2, '2025-08-02', 2.50),
(3, '2025-08-03', 3.00);

-- Order Details
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 10, 2.50, 0.00),
(1, 2, 5, 1.20, 0.10),
(2, 3, 2, 3.00, 0.00),
(3, 1, 1, 2.50, 0.00);

-- 1. Simple SELECT: Retrieve all columns from customers
SELECT * FROM customers;

-- 2. Column Selection: Select specific columns (name, email, city)
SELECT name, email, city FROM customers;

-- 3. WHERE Filtering: Find customers from Lahore
SELECT * FROM customers WHERE city = 'Lahore';

-- 4. Multiple Conditions: Customers from Pakistan AND registered after 2025-08-01
SELECT * FROM customers
WHERE city IN ('Lahore', 'Karachi')
  AND registration_date > '2025-08-01';

-- 5. ORDER BY: Sort customers by registration date (newest first)
SELECT * FROM customers
ORDER BY registration_date DESC;

-- 6. COUNT with GROUP BY: Count customers by city
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city;

-- 7. SUM with GROUP BY: Total sales by product category
SELECT c.category_name, SUM(od.quantity * od.unit_price) AS total_sales
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name;

-- 8. AVG with GROUP BY: Average order value by customer
SELECT c.name, AVG(o.total_amount) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 9. HAVING Clause: Cities with more than 1 customer
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;

-- 10. MAX/MIN with GROUP BY: Highest and lowest order values by customer
SELECT c.name,
       MAX(o.total_amount) AS max_order,
       MIN(o.total_amount) AS min_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 11. INNER JOIN: Customer names with their order details
SELECT c.name, o.order_id, od.product_id, od.quantity, od.unit_price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id;

-- 12. LEFT JOIN: All customers and their orders (including customers without orders)
SELECT c.name, o.order_id, o.total_amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 13. RIGHT JOIN: All products and sales data (including unsold products)
SELECT p.product_name, od.order_id, od.quantity
FROM products p
RIGHT JOIN order_details od ON p.product_id = od.product_id;

-- 14. Multiple JOINs: Customer, order, and product information combined
SELECT c.name, o.order_date, p.product_name, od.quantity, od.unit_price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id;

-- 15. Complex Query: Monthly sales report (total sales per month)
SELECT DATE_TRUNC('month', o.order_date) AS month,
       SUM(o.total_amount) AS monthly_sales
FROM orders o
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;

