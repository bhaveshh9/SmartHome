-- Smart Home Database Schema
-- Run this in phpMyAdmin or MySQL console

CREATE DATABASE IF NOT EXISTS smarthome_db;
USE smarthome_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Rooms Table
CREATE TABLE IF NOT EXISTS rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL,
    room_type VARCHAR(50) DEFAULT 'General'
);

-- Devices Table
CREATE TABLE IF NOT EXISTS devices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    device_name VARCHAR(100) NOT NULL,
    device_type VARCHAR(50) NOT NULL,
    room_id INT,
    status VARCHAR(10) DEFAULT 'OFF',
    icon VARCHAR(50) DEFAULT 'bulb',
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE SET NULL
);

-- Device Logs Table
CREATE TABLE IF NOT EXISTS device_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    device_id INT,
    action VARCHAR(20),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (device_id) REFERENCES devices(id) ON DELETE CASCADE
);

-- Insert sample rooms
INSERT INTO rooms (room_name, room_type) VALUES
('Living Room', 'Common'),
('Bedroom', 'Private'),
('Kitchen', 'Common'),
('Bathroom', 'Private');

-- Insert sample devices
INSERT INTO devices (device_name, device_type, room_id, status, icon) VALUES
('Ceiling Light', 'Light', 1, 'OFF', 'bulb'),
('Ceiling Fan', 'Fan', 1, 'OFF', 'fan'),
('Bedroom Light', 'Light', 2, 'ON', 'bulb'),
('AC Unit', 'AC', 2, 'OFF', 'ac'),
('Kitchen Light', 'Light', 3, 'ON', 'bulb'),
('Smart TV', 'TV', 1, 'OFF', 'tv');

-- Insert a default user (password: admin123)
INSERT INTO users (username, password, full_name) VALUES
('admin', 'admin123', 'Home Admin');
