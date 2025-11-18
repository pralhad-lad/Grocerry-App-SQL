CREATE DATABASE Grocerry_Store;

USE Grocerry_Store;

CREATE TABLE Users(
user_id INT,
name VARCHAR(255),
email VARCHAR(255),
password VARCHAR(255),
phone VARCHAR(12),
created_at DATETIME,
PRIMARY KEY (user_id)
);

CREATE TABLE categories(
category_id INT PRIMARY KEY,
name VARCHAR(255)
);

CREATE TABLE products(
product_id INT PRIMARY KEY,
name VARCHAR(255),
category_id INT,
price INT,
stock INT,
description TEXT,
is_available BOOLEAN,
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);


CREATE TABLE cart_Items(
cart_item_id INT PRIMARY KEY,
user_id INT,
product_id INT,
quantity INT,
FOREIGN KEY (user_id) REFERENCES Users(user_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE addresses(
address_id INT PRIMARY KEY,
user_id INT,
street VARCHAR(100),
City VARCHAR(100),
State VARCHAR(50),
pincode VARCHAR(10),
is_default BOOLEAN,
FOREIGN KEY(user_id) REFERENCES Users(user_id)
);

CREATE TABLE orders(
order_id INT PRIMARY KEY,
user_id INT,
address_id INT,
total_amount DECIMAL(10,2),
status VARCHAR(50),
place_At VARCHAR(50),
FOREIGN KEY (user_id) REFERENCES Users(user_id),
FOREIGN KEY (address_id) REFERENCES addresses(address_id)
);

CREATE TABLE order_Items(
order_item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
price INT,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);


CREATE TABLE payments(
payment_id INT PRIMARY KEY,
order_id INT,
payment_method VARCHAR(100),
payment_status VARCHAR(100),
paid_at DATETIME,
FOREIGN KEY(order_id) REFERENCES orders(order_id)
);


SELECT * FROM Users;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM cart_items;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM addresses;
SELECT * FROM payments;





