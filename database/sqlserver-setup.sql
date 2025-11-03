-- SQL Server Database Setup Script for NVC Bookstore
-- Execute this script to create database and tables

-- Create Database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'BookStoredb')
BEGIN
    CREATE DATABASE BookStoredb;
END
GO

USE BookStoredb;
GO

-- Create Books Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'books')
BEGIN
    CREATE TABLE books (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        title NVARCHAR(255) NOT NULL,
        author NVARCHAR(255) NOT NULL,
        publisher NVARCHAR(255) NOT NULL,
        quantity INT NOT NULL
    );
    CREATE INDEX idx_title ON books(title);
END
GO

-- Create Users Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'users')
BEGIN
    CREATE TABLE users (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        username NVARCHAR(255) NOT NULL UNIQUE,
        password NVARCHAR(255) NOT NULL,
        enabled BIT DEFAULT 1
    );
END
GO

-- Create User Roles Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'user_roles')
BEGIN
    CREATE TABLE user_roles (
        user_id BIGINT NOT NULL,
        role NVARCHAR(50) NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
    );
    CREATE INDEX idx_user_id ON user_roles(user_id);
END
GO

-- Insert Sample Books (Optional)
IF NOT EXISTS (SELECT * FROM books)
BEGIN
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
END
GO

-- Verify data
SELECT 'Books Table:' AS Info;
SELECT * FROM books;
GO

PRINT 'Users will be created automatically by Spring Boot application';
GO

