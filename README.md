# 🩸 Blood Bank Management System

## Overview
A comprehensive web application for managing blood bank operations, tracking inventory, donor appointments, and handling urgent hospital requests with multithreaded real-time alerts.

## SDG Alignment
This project directly supports **SDG 3: Good Health and Well-being** by ensuring timely availability of blood for emergencies.

## Technologies Used
- **Spring MVC** - Web layer and request handling
- **Hibernate** - ORM and database operations
- **JSP/JSTL** - View rendering
- **JDBC** - Database connectivity
- **Multithreading** - Real-time alerts and parallel processing
- **MySQL** - Database
- **Bootstrap 5** - Frontend styling
- **Maven** - Build automation

## Features
- ✅ Real-time blood inventory tracking
- ✅ Donor management system
- ✅ Hospital request handling with urgency levels
- ✅ Multithreaded low stock alerts
- ✅ Automatic donor notification for urgent requests
- ✅ Interactive dashboard with charts
- ✅ User authentication (Login/Register)
- ✅ Responsive modern UI

## Project Structure

## Prerequisites
- Java 11 or higher
- Apache Tomcat 9.0
- MySQL 8.0
- Maven 3.8+
- Eclipse IDE (recommended)

## Setup Instructions

### 1. Database Setup
Open MySQL Workbench and run:
```sql
CREATE DATABASE bloodbank_db;
USE bloodbank_db;

CREATE TABLE blood_types (
    id INT PRIMARY KEY AUTO_INCREMENT,
    type VARCHAR(3) UNIQUE NOT NULL
);

CREATE TABLE blood_stock (
    id INT PRIMARY KEY AUTO_INCREMENT,
    blood_type_id INT,
    quantity_units INT DEFAULT 0,
    min_threshold INT DEFAULT 10,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (blood_type_id) REFERENCES blood_types(id)
);

INSERT INTO blood_types (type) VALUES 
('A+'), ('A-'), ('B+'), ('B-'), ('AB+'), ('AB-'), ('O+'), ('O-');

INSERT INTO blood_stock (blood_type_id, quantity_units) 
SELECT id, 15 FROM blood_types;