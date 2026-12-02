CREATE DATABASE IF NOT EXISTS estoque_db;

USE estoque_db;

-- Users Table
CREATE TABLE Users (
    IdUser INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- Products Table
CREATE TABLE Products (
    IdProduct INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0
);

-- Movements Table
CREATE TABLE Movements (
    IdMovement INT AUTO_INCREMENT PRIMARY KEY,
    IdProduct INT NOT NULL,
    FOREIGN KEY (IdProduct) REFERENCES Products(IdProduct),
    type ENUM('entry', 'exit') NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    movement_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Initial Products
INSERT INTO Products (name, description, price, quantity) VALUES
('Keyboard', 'Mechanical keyboard with LED lighting', 280.00, 20),
('Mouse', 'Wireless gaming mouse', 190.00, 35),
('Monitor', '30-inch curved monitor', 750.00, 12),
('Headset', 'Wireless gaming headset', 200.00, 18),
('Laptop', 'Core i5 laptop', 3500.00, 5);
