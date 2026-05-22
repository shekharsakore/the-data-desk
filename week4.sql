CREATE DATABASE user_management;
USE user_management;

-- Create table to save usernames and passwords
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,        -- Unique number for each user
    username VARCHAR(50) UNIQUE NOT NULL,     -- Username (must be unique)
    password VARCHAR(255) NOT NULL,           -- Password (encrypted)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- When account was created
);