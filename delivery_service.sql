
CREATE DATABASE IF NOT EXISTS delivery_service;
USE delivery_service;

CREATE TABLE IF NOT EXISTS couriers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description VARCHAR(200)
);

CREATE TABLE IF NOT EXISTS deliveries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_reference INT NOT NULL,
    description VARCHAR(200) NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('fatmizzo', '064926834', 'motorcycle', 'HIP HOP IS DEAD'),
('amine', '0612345678', 'car', 'Courier'),
('yassine', '0623456789', 'motorcycle', 'Courier'),
('hamza', '0634567890', 'car', 'Courier'),
('mehdi', '0645678901', 'motorcycle', 'Courier');



INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
(99999, 'Office supplies delivery', 275.00, 'pending', '2026-12-20', 7);