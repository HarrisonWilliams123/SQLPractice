/* ============================================================
   DATABASE 2: E-COMMERCE STORE
   ============================================================ */

CREATE DATABASE ecommerce_practice;
USE ecommerce_practice;

/* ------------------ CUSTOMERS ------------------ */
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/* ------------------ PRODUCTS ------------------ */
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

/* ------------------ ORDERS ------------------ */
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

/* ------------------ ORDER ITEMS ------------------ */
CREATE TABLE order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

/* ------------------ PAYMENTS ------------------ */
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    method VARCHAR(50),
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

/* ------------------ SAMPLE DATA ------------------ */
INSERT INTO customers (full_name, email, city) VALUES
('Harrison Williams', 'harrison@shop.com', 'Atlanta'),
('Sophia Martinez', 'sophia@shop.com', 'Athens'),
('Liam Johnson', 'liam@shop.com', 'Savannah'),
('Olivia Brown', 'olivia@shop.com', 'Augusta');

INSERT INTO products (name, category, price, stock) VALUES
('Mechanical Keyboard', 'Electronics', 89.99, 50),
('Wireless Mouse', 'Electronics', 29.99, 120),
('Noise-Canceling Headphones', 'Audio', 199.99, 35),
('Office Chair', 'Furniture', 149.99, 20),
('LED Desk Lamp', 'Furniture', 39.99, 75);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-07-01', 'Completed'),
(2, '2026-07-02', 'Completed'),
(3, '2026-07-03', 'Pending'),
(1, '2026-07-04', 'Completed');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 1),
(4, 5, 3);

INSERT INTO payments (order_id, amount, method) VALUES
(1, 149.97, 'Credit Card'),
(2, 199.99, 'PayPal'),
(4, 119.97, 'Credit Card');
