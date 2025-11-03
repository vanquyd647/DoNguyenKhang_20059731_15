-- MariaDB Database Setup Script for NVC Bookstore
-- Execute this script to create database and tables

-- Create Database
CREATE DATABASE IF NOT EXISTS BookStoredb;
USE BookStoredb;

-- Create Books Table
CREATE TABLE IF NOT EXISTS books (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    publisher VARCHAR(255) NOT NULL,
    quantity INT NOT NULL,
    INDEX idx_title (title)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    enabled BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create User Roles Table
CREATE TABLE IF NOT EXISTS user_roles (
    user_id BIGINT NOT NULL,
    role VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert Sample Books (Optional)
INSERT INTO books (title, author, publisher, quantity) VALUES
('Clean Code', 'Robert C. Martin', 'Prentice Hall', 15),
('Design Patterns', 'Gang of Four', 'Addison-Wesley', 10),
('The Pragmatic Programmer', 'Andrew Hunt', 'Addison-Wesley', 20),
('Introduction to Algorithms', 'Thomas H. Cormen', 'MIT Press', 8),
('Head First Java', 'Kathy Sierra', 'O''Reilly Media', 12),
('Effective Java', 'Joshua Bloch', 'Addison-Wesley', 18),
('Spring in Action', 'Craig Walls', 'Manning Publications', 14),
('Java Concurrency in Practice', 'Brian Goetz', 'Addison-Wesley', 9),
('Refactoring', 'Martin Fowler', 'Addison-Wesley', 11),
('Code Complete', 'Steve McConnell', 'Microsoft Press', 7);

-- Verify data
SELECT 'Books Table:' AS Info;
SELECT * FROM books;

SELECT 'Users will be created automatically by Spring Boot application' AS Info;

