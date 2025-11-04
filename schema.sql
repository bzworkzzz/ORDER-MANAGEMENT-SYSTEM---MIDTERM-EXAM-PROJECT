-- ===========================
-- DATABASE: FoodieExpressDB
-- ===========================
CREATE DATABASE IF NOT EXISTS FoodieExpressDB;
USE FoodieExpressDB;

-- ===========================
-- TABLE: users
-- ===========================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('superadmin','admin') NOT NULL DEFAULT 'admin',
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ===========================
-- TABLE: products
-- ===========================
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(255),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ===========================
-- TABLE: orders
-- ===========================
CREATE TABLE IF NOT EXISTS orders (
    id BIGINT PRIMARY KEY,
    cashier_id INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cashier_id) REFERENCES users(id)
);

-- ===========================
-- TABLE: order_items
-- ===========================
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- ===========================
-- SAMPLE DATA
-- ===========================
-- Superadmin
INSERT INTO users (username, password, role) VALUES ('superadmin', '12345', 'superadmin');

-- Sample products
INSERT INTO products (name, price, image_url) VALUES 
('Cheeseburger', 150.00, 'https://example.com/burger.jpg'),
('Spaghetti', 120.00, 'https://example.com/spaghetti.jpg'),
('Fries', 50.00, 'https://example.com/fries.jpg');
