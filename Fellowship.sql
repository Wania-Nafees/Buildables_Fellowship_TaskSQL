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
