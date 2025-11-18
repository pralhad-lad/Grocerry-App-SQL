use grocerry_store;

-- 1.	Retrieve all records from the Users table.
SELECT * FROM users;

-- 2.	List all available products
SELECT * FROM products;

-- 3.	Get all categories from the categories table.
SELECT * FROM categories;

-- 4.	Show names and prices of all products.
SELECT name,price
FROM products;

-- 5.	Find products that are out of stock.
SELECT * 
FROM products
WHERE is_available = 0;

-- 6.	List users who registered after a specific date.
SELECT * FROM users
WHERE created_at > 2024-12-23;

-- 7.	Count the total number of users.
SELECT COUNT(*) As total_No_Of_User
FROM users;

-- 8.	Get names of users along with their phone numbers.
SELECT name,phone
FROM users;

-- 9.	Show all cart items.
SELECT * FROM cart_items;

-- 10.	Retrieve the details of the first 10 users.
SELECT * FROM users
LIMIT 10;

-- 11.	List all distinct cities in the addresses.
SELECT DISTINCT city 
FROM addresses;

-- 12.	Find the total number of products in each category.
SELECT name, COUNT(name)
FROM categories
GROUP BY name;

-- 13.	Show users along with their address details.
SELECT u.name,
 a.street,
a.city,
a.state,
a.pincode
FROM addresses a 
JOIN users u ON u.user_id = a.user_id;


-- 14.	Get the product name and stock for each product.
SELECT name,product_id,stock
FROM products;

-- 15.	Display users who have placed orders.
SELECT  u.name,
u.email,
u.email,
o.order_id,
o.total_amount,
o.status,
o.place_At
FROM orders o
JOIN users u ON o.user_id = u.user_id;

-- 16.	Show all orders along with their total amount.
SELECT order_id,status,place_At,total_amount
FROM orders;

-- 17.	Retrieve all products in a specific category.
SELECT p.product_id,
p.name AS product_name,
p.price,
p.stock,
p.description,
p.is_available,
c.name AS category_name,
c.category_id
FROM products p
JOIN categories c ON c.category_id = p.category_id
WHERE c.category_id = '1';


-- 18.	Get a list of default addresses.
SELECT * 
FROM addresses
WHERE is_default = '1';

-- 19.	Count how many users are from each state.
SELECT state, COUNT(DISTINCT user_id) AS user_count
FROM addresses
GROUP BY state;

-- 20.	Show the number of items in each cart.
SELECT cart_item_id, COUNT(*) As No_Of_Items
FROM cart_items
GROUP BY cart_item_id;

-- 21.	Display all orders placed on a specific date.
SELECT o.order_id,
o.user_id,
o.address_id,
o.total_amount,
o.status,
o.place_At
ppaid_at
FROM orders o 
LEFT JOIN payments p ON p.order_id = o.order_id
WHERE p.paid_at = '2025-01-01 10:15:00';


-- 22.	Retrieve the total number of orders.
SELECT COUNT(*) FROM orders;

-- 23.	Find all orders with status = 'Delivered'.
SELECT *
FROM orders
WHERE status = 'Delivered';

-- 24.	Get the total number of payments made.
SELECT COUNT(*) AS total_Payment
FROM payments;

-- 25.	Show all products priced above ₹500.
SELECT *
FROM products
WHERE price > 500;

-- 26.	Find users who have more than one address.
SELECT user_id, COUNT(*) AS address_count
FROM addresses
GROUP BY user_id
HAVING COUNT(*) > 1;


-- 27.	List names of all products sorted by price descending.
SELECT *
FROM products
ORDER BY price DESC;

-- 28.	Get the average product price.
SELECT AVG(price)
FROM products;

-- 29.	Show all payments with payment method as 'UPI'.
SELECT * 
FROM payments
WHERE payment_method = 'UPI';

-- 30.	List products with the description containing the word 'organic'.
SELECT *
FROM products
WHERE description LIKE '%organic%';

-- 31.	Retrieve orders placed by a specific user.
SELECT *
FROM orders 
WHERE user_id = '1';

SELECT u.name,
u.email,
u.user_id
FROM users u 
LEFT JOIN orders o ON u.user_id = o.user_id
WHERE u.user_id = '1';

-- 32.	Find the maximum product price.
SELECT MAX(price)
FROM products;

-- 33.	Get the minimum stock value.
SELECT MIN(stock)
FROM products;

-- 34.	Retrieve all orders with total amount above ₹1000.
SELECT * 
FROM orders
WHERE total_amount > '1000';

-- 35.	Find all users whose name starts with 'A'.
SELECT *
FROM users
WHERE name LIKE 'A%';

-- 36.	Show email addresses of all users.
SELECT name,email
FROM users;

-- 37.	Get users and their order status.
SELECT u.name,
o.status
FROM users u
JOIN orders o ON u.user_id = o.user_id;

-- 38.	List products where is_available = true.
SELECT *
FROM products
WHERE is_available = '1';

-- 39.	Retrieve cart items with quantity more than 2.
SELECT *
FROM order_items
WHERE quantity > '2';

-- 40.	List products that are out of stock (stock = 0).
SELECT *
FROM products
WHERE is_available = '0';

-- 41.	Find the number of products in each category.
SELECT category_id, name, COUNT(*) AS product_count
FROM categories
GROUP BY category_id;

-- 42.	Get a count of all orders per user.
SELECT COUNT(*)
FROM orders;

SELECT u.name,
u.email,
COUNT(o.order_id) AS order_count
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id,u.name,u.email;


-- 43.	Retrieve addresses where is_default = true.
SELECT *
FROM addresses
WHERE is_default = true;

-- 44.	Show all users from 'Maharashtra'.
SELECT *
FROM addresses
WHERE state = 'Maharashtra';

-- 45.	Display product names that cost less than ₹200.
SELECT *
FROM products
WHERE price > 200;

-- 46.	Show all payments made after a specific date.
SELECT * FROM payments
WHERE paid_at > "2025-01-01";

-- 47.	List orders with status = 'Pending'.
SELECT * FROM orders
WHERE status = "Pending";


-- 48.	Count how many users placed at least one order.
SELECT order_id,COUNT(*) FROM orders
GROUP BY order_id
ORDER BY order_id DESC;

-- 49.	Get total quantity of products in all carts.
SELECT SUM(quantity) 
FROM cart_items;

-- 50.	Display all cities and how many users live in each.
SELECT city, COUNT(DISTINCT user_id) 
FROM addresses
GROUP BY city;

-- 51.	List names of all users and their order total.
SELECT u.name,
SUM(o.total_amount) AS order_total_amount
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.name;

-- 52.	Show orders and their payment status.
SELECT o.order_id,
o.user_id,
o.total_amount,
o.status,
p.payment_id,
p.payment_status
FROM orders o
JOIN payments p ON p.order_id = o.order_id;


-- 53.	List products that are both in stock and available.
SELECT * FROM products
WHERE stock > 0 AND is_available="1";

-- 54.	Find all orders from a particular city.
SELECT o.order_id,
o.address_id,
o.total_amount,
o.status,
a.city
FROM orders o 
JOIN addresses a ON a.address_id = o.address_id
WHERE a.city = "Pune";

-- 55.	Get users who have never placed any order.
SELECT * 
FROM users 
WHERE user_id NOT IN (
		SELECT DISTINCT user_id 
        FROM users );
        
        
-- 56.	Retrieve orders that have no items.
SELECT *
FROM orders
WHERE order_id NOT IN (
		SELECT DISTINCT order_id
        FROM orders);
        
-- 57.	Count the number of cart items per user.
SELECT user_id, COUNT(*) AS total_cart_items
FROM cart_items
GROUP BY user_id;

-- 58.	Show the most expensive product.
SELECT * 
FROM products
ORDER BY price DESC
LIMIT 1;

-- 59.	Show the least expensive product.
SELECT *
FROM products
ORDER BY price ASC
LIMIT 1;

-- 60.	List users who placed more than one order.
SELECT user_id, COUNT(*) AS total_orders
FROM orders
GROUP BY user_id
HAVING COUNT(*) > 1;

-- 61.	Show products with description length more than 50 characters.
SELECT *
FROM products
WHERE LENGTH(description) > 50;

-- 62.	List all addresses where pincode starts with '4'.
SELECT *
FROM addresses
WHERE pincode LIKE "4%";

-- 63.	Display cart items for a particular product.
SELECT *
FROM cart_items
WHERE cart_item_id = 100;


-- 64.	Retrieve all order items where quantity > 5.
SELECT *
FROM order_items
WHERE quantity >= 5;


-- 65.	Show orders with more than 2 items.
SELECT order_id, COUNT(*) As item_count
FROM order_items
GROUP BY order_id
HAVING COUNT(*) > 2;


-- 66.	Get users and their number of cart items.
SELECT 
    u.user_id,
    u.name,
    COUNT(ci.cart_item_id) AS number_of_cart_items
FROM Users u
LEFT JOIN cart_Items ci ON u.user_id = ci.user_id
GROUP BY u.user_id, u.name;


-- 67.	Display users and the cities they live in.
SELECT u.name,
a.city
FROM users u 
LEFT JOIN addresses a ON u.user_id = a.user_id
GROUP BY a.city,u.name;

-- 68.	Find the average number of orders per user.
SELECT 
	ROUND(COUNT(o.order_id) * 1.0 / COUNT(DISTINCT u.user_id),2) AS avg_orders_per_user
FROM users u 
LEFT JOIN orders o ON u.user_id = o.user_id;

-- 69.	List orders with cancelled record.
SELECT *
FROM orders
WHERE status = "Cancelled";

-- 70.	Show all users who have both orders and payments.
SELECT DISTINCT 
	u.user_id,
	u.name,
	u.email
FROM
	users u 
JOIN 
	orders o ON o.user_id = u.user_id
JOIN 
	payments p ON p.order_id = o.order_id;
    
-- 71.	List products with price between ₹100 and ₹500.
SELECT 
	name,price,
    description,stock,
    is_available
FROM products
WHERE price BETWEEN 100 AND 500;


-- 72.	Display all products sorted by name.
SELECT * 
FROM products
ORDER BY name ASC;

-- 73.	Show users ordered by registration date.
SELECT 
	name, email,phone,created_at
FROM users
ORDER BY created_at DESC;

-- 74.	Get a list of users and their default address.
SELECT 
	u.name,
	a.street,
	a.city,
	a.state,
	a.is_default
FROM users u 
LEFT JOIN addresses a ON a.user_id = u.user_id;

-- 75.	List all categories in alphabetical order.
SELECT *
FROM categories
ORDER BY name ASC;


