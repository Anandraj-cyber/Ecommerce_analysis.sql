create database joins
use joins
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10, 2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers VALUES
(1, 'Anand', 'anand@example.com'),
(2, 'Priya', 'priya@example.com'),
(3, 'Rahul', 'rahul@example.com'),
(4, 'Sita', 'sita@example.com'),
(5, 'Arjun', 'arjun@email.com'),
(6, 'Kavya', 'kavya@email.com'),
(7, 'Ramesh', 'ramesh@email.com'),
(8, 'Divya', 'divya@email.com'),
(9, 'Sanjay', 'sanjay@email.com'),
(10, 'Meena', 'meena@email.com');

INSERT INTO products VALUES
(1, 'Laptop', 60000),
(2, 'Headphones', 2500),
(3, 'Keyboard', 1500),
(4, 'Monitor', 8000),
(5, 'Mouse', 700),
(6, 'Printer', 12000),
(7, 'Webcam', 2500),
(8, 'Speakers', 3000);

INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(101, 1, 1, 1, '2025-07-10'),
(102, 1, 2, 2, '2025-07-11'),
(103, 2, 2, 1, '2025-07-11'),
(104, 3, 3, 1, '2025-07-12'),
(105, 4, 4, 2, '2025-07-13'),
(106, 5, 5, 3, '2025-07-14'),
(107, 6, 6, 1, '2025-07-15'),
(108, 2, 1, 1, '2025-07-16'),
(109, 3, 7, 1, '2025-07-16'),
(110, 4, 8, 2, '2025-07-17');

-- List all orders with customer names and product names.
select * from customers
select * from products
select * from orders
SELECT 
    orders.order_id,
    customers.name AS customer_name,
    products.name
FROM 
    orders
JOIN 
    customers ON orders.customer_id = customers.customer_id
JOIN 
    products ON orders.product_id = products.product_id;
-- Show the order date, customer name, and price of each product ordered. 
select * from orders
select * from products
select * from customers
SELECT 
    orders.order_date,
    customers.name AS customer_name,
    products.price
FROM 
    orders
JOIN 
    customers ON orders.customer_id = customers.customer_id
JOIN 
    products ON orders.product_id = products.product_id;
-- Find all customers who have placed an order. 
select customers.name as full_name,
orders.order_id as placed_order
from orders
join customers on orders.customer_id = customers.customer_id;

-- List all products that have been ordered at least once

select * from products;
select * from orders;
select * from customers;
select products.name as product_name,
products.product_id
from products
join orders on orders.product_id = products.product_id;

-- Show each customer with their corresponding orders (including those with no orders).
select customers.name as name,
orders.order_id
from customers
left join orders on orders.customer_id = customers.customer_id;

-- customer who never placed any orders
SELECT 
    customers.name AS name
FROM 
    customers
LEFT JOIN 
    orders ON customers.customer_id = orders.customer_id
WHERE 
    orders.order_id IS NULL;
-- Display the total amount spent by each customer (sum of product prices).alter
select * from products;
select * from customers;
select * from orders;
SELECT 
    customers.name AS customer_name,
    SUM(products.price * orders.quantity) AS total_spent
FROM 
    customers
JOIN 
    orders ON customers.customer_id = orders.customer_id
JOIN 
    products ON orders.product_id = products.product_id
GROUP BY 
    customers.customer_id, customers.name;


-- products ordered most
SELECT 
    products.name AS product_name,
    SUM(orders.quantity) AS total_quantity_ordered
FROM 
    products
JOIN 
    orders ON products.product_id = orders.product_id
GROUP BY 
    products.product_id, products.name
ORDER BY 
    total_quantity_ordered DESC
LIMIT 5;
-- Show the total number of orders placed for each product. 
select * from orders;
select * from products;
select sum(orders.quantity) as total_no_of_orders,
orders.product_id
from orders
join products on products.product_id = orders.product_id
group by product_id;
-- Find customers who have ordered more than 2 different products.

SELECT 
    customers.customer_id,
    customers.name AS customer_name,
    COUNT(DISTINCT orders.product_id) AS distinct_products_ordered
FROM 
    customers
JOIN 
    orders ON customers.customer_id = orders.customer_id
GROUP BY 
    customers.customer_id, customers.name
HAVING 
    COUNT(DISTINCT orders.product_id) > 2;
    
SELECT 
    order_id, 
    quantity,
    CASE
        WHEN quantity > 30 THEN 'The quantity is greater than 30'
        WHEN quantity = 30 THEN 'The quantity is 30'
        ELSE 'The quantity is under 30'
    END AS QuantityText
FROM 
    Orders;
    
    
SELECT CURRENT_USER();    





    
