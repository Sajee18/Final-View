CREATE DATABASE IF NOT EXISTS oceanview;
USE oceanview;

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(50) NOT NULL,
    rate_per_night DECIMAL(10,2) NOT NULL
);

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'staff', 'customer') NOT NULL,
    full_name VARCHAR(100),
    contact VARCHAR(20)
);

CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    guest_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    contact_number VARCHAR(20),
    room_id INT,
    check_in DATE,
    check_out DATE,
    total_cost DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

-- Insert roles and rooms
INSERT INTO users (username, password, role, full_name, contact) VALUES 
('admin1', 'admin123', 'admin', 'System Admin', '0112233445'),
('staff1', 'staff123', 'staff', 'Front Desk', '0119988776'),
('cust1', 'cust123', 'customer', 'John Doe', '0771234567');

INSERT INTO rooms (room_type, rate_per_night) VALUES 
('Standard', 50.00),
('Deluxe', 100.00),
('Suite', 200.00);

CREATE TABLE activity_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action_desc VARCHAR(255) NOT NULL,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
