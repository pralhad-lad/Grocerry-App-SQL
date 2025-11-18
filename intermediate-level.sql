USE grocerry_store;

-- 1.	Join Users, orders, and payments to show user name, order ID, and payment status.
SELECT 
	u.name,
    o.order_id,
    p.payment_status
FROM users u 
JOIN orders o ON u.user_id = o.user_id
JOIN payments p ON o.order_id = p.order_id;

-- 2.	List product names along with category names.
SELECT 
	p.name,
    c.name
FROM products p 
JOIN categories c ON c.category_id = p.category_id;
	
-- 3.	Show order details including user name and city.
SELECT 
	o.order_id,
	u.name,
    u.email,
    a.city
FROM orders o 
JOIN users u ON u.user_id = o.user_id
JOIN addresses a ON u.user_id = a.user_id;

-- 4.	Find total amount spent by each user.
SELECT 
	u.user_id,
    u.name,
    u.email,
    SUM(o.total_amount) AS total_spent
FROM users u 
JOIN orders o ON o.user_id = u.user_id
GROUP BY u.user_id,u.name,u.email;

-- 5.	Display all cart items with product and user names.
SELECT
	p.name,
    u.name,
    c.cart_item_id
FROM cart_items c 
JOIN products p ON p.product_id = c.product_id
JOIN users u ON u.user_id = c.user_id;

-- 6.	List categories with more than 3 products.
SELECT 
	c.category_id, c.name, COUNT(p.product_id) AS product_count
FROM categories c 
JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id,c.name
HAVING COUNT(p.product_id) > 1;


-- 7.	Show top 5 most ordered products.
SELECT 
	p.product_id,
    p.name,
    SUM(oi.quantity) AS total_ordered_quantity
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id,p.name
ORDER BY total_ordered_quantity DESC 
LIMIT 5;

-- 8.	Display product details and quantity sold (from order_Items).
SELECT 
	p.product_id,
    p.name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p 
JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id,p.name;

-- 9.	Retrieve the most popular product category.
SELECT 
	c.category_id,
    c.name AS category_Name,
    SUM(oi.quantity) AS total_quantity_sold
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id 
GROUP BY c.category_id,c.name
ORDER BY total_quantity_sold DESC
LIMIT 1;

 
-- 10.	Show how many orders each user placed and their total spend.
SELECT 
	u.user_id,
    u.name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_amount
FROM users u 
JOIN orders o ON o.user_id = u.user_id
GROUP BY u.user_id,u.name;

-- 11.	List cities with the highest number of users.
SELECT 
	city,
    COUNT(DISTINCT user_id) AS total_users
FROM addresses 
GROUP BY city
ORDER BY total_users DESC;

-- 12.	Show products never added to any cart.
SELECT 
	p.name,
    p.product_id
FROM products p 
LEFT JOIN cart_items c ON c.product_id = p.product_id
WHERE c.product_id IS NULL;

    
-- 13.	Display users who made at least one payment.
SELECT 
	u.name,
    u.user_id
FROM users u 
JOIN orders o ON o.user_id = u.user_id
JOIN payments p ON p.order_id = o.order_id;


-- 14.	Show orders without any associated address.
SELECT 
	o.order_id,
    o.user_id,
    o.total_amount,
    o.status
FROM orders o 
LEFT JOIN addresses a ON a.address_id = o.address_id
WHERE a.address_id IS NULL;


-- 15.	List users who placed orders but didn’t make payments.
-- 16.	Get the average order value per user.
-- 17.	List all cart items with product price included.
-- 18.	Retrieve users who placed orders over ₹2000.
-- 19.	Find how many products are available in each category.
-- 20.	Show each order with number of items in it.
-- 21.	Retrieve most recent 5 orders.
-- 22.	Find products that are never purchased.
-- 23.	List users who have addresses in more than one state.
-- 24.	Show number of default and non-default addresses.
-- 25.	Find the city with most orders placed.
-- 26.	List users and the number of categories they ordered from.
-- 27.	Display product-wise sales amount.
-- 28.	Find the order with the highest total.
-- 29.	Show products with average selling price.
-- 30.	Find users who have the same phone number.
-- 31.	Display users who haven't updated their password.
-- 32.	List users who placed orders but don’t have a cart.
-- 33.	Show how many orders are in each status.
-- 34.	Find users who paid via cash.
-- 35.	List products with total stock value (price * stock).
-- 36.	Show how many items each product sold.
-- 37.	List total quantity of each product sold.
-- 38.	Find products purchased more than 10 times.
-- 39.	Show all payment statuses for each user.
-- 40.	List most used payment methods.
-- 41.	Show number of users added per month.
-- 42.	Find the highest value cart.
-- 43.	Get the total orders per day.
-- 44.	Show users who placed orders on multiple days.
-- 45.	Retrieve addresses shared by multiple users.
-- 46.	List categories never used in any order.
-- 47.	Find total cart value per user.
-- 48.	Retrieve orders where the number of items > 5.
-- 49.	Show city-wise order totals.
-- 50.	Display the total paid amount per user
