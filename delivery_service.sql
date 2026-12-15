create database delivery_service;
USE delivery_service;


create table couriers(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL  UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle' , 'car') NOT NULL ,
    description VARCHAR(200)
);


create table deliveries(
    id INT UNIQUE PRIMARY KEY AUTO_INCREMENT,
    order_reference INT NOT NULL,
    description VARCHAR(200) NOT  NULL,
    amount DECIMAL(10,2) NOT NULL CHECK(amount>0),
    status  ENUM('pending' , 'delivered') NOT NULL,
    
    delivery_date DATE NOT NULL, 
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);


INSERT into couriers( name, phone, vehicle_type, description)
VALUES( 'fatmizzo' , '064926834' , 'motorcycle' , 'HIP HOP IS DEAD');
VALUES( 'fatmizzo' , '064926834' , 'motorcycle' , 'HIP HOP IS DEAD');
VALUES( 'fatmizzo' , '064926834' , 'motorcycle' , 'HIP HOP IS DEAD');
VALUES( 'fatmizzo' , '064926834' , 'motorcycle' , 'HIP HOP IS DEAD');
VALUES( 'fatmizzo' , '064926834' , 'motorcycle' , 'HIP HOP IS DEAD');