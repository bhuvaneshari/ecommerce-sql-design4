create database eco_db1;
use eco_db1;

CREATE TABLE Customers1(
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city varchar(90)
);


CREATE TABLE Categories1(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);


CREATE TABLE products1 (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2),
    stock INT DEFAULT 10
);



CREATE TABLE Orders1 (
    order_id INT PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(10, 2)
    );


CREATE TABLE Order_Items1 (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders1(order_id),
    FOREIGN KEY (product_id) REFERENCES Products1(product_id)
);
INSERT INTO customers1 VALUES ('Anu', 'anu@example.com', '9876543345', 'Dharwad, India');
INSERT INTO customers1 VALUES ('Bharath batt', 'bharath@example.com', '9345543345', 'Bengaluru, India');
INSERT INTO customers1 VALUES ('sham', NULL, '9998887776', 'Mumbai, India');
INSERT INTO products1 VALUES (143,'smart phone', 'Vidioes,social media', 2129.99,25);
INSERT INTO products1 VALUES (123,'Wireless Mouse', 'Ergonomic design', 3799.99,10);
INSERT INTO products1 VALUES (120,'keypad', 'design', 799.99, 13);
INSERT INTO products1 VALUES (121,'charger', 'elcronic', 1799.99, 22);
INSERT INTO Orders1 VALUES (100,'2025-08-09',53.4);
INSERT INTO Orders1 VALUES (200,'2025-08-012',51.4);
INSERT INTO Orders1 VALUES (230,'2025-01-09',50.4);
SET SQL_SAFE_UPDATES = 0;

UPDATE products1
SET price = 2799.99
WHERE name = 'smart phone';

UPDATE customers1
SET email = 'sham@example.com', phone = '8888888888'
WHERE name = 'sham';


DELETE FROM customers1
WHERE name = 'Anu';

DELETE FROM products1
WHERE product_id = 120;

select * from products1;
select * from customers1;


SELECT name, price FROM products1;

SELECT * FROM products1
WHERE price > 1000 AND stock > 15;

SELECT * FROM products1
WHERE name = 'Smartwatch' OR price < 500;


SELECT * FROM customers1
WHERE name LIKE 'A%';


SELECT * FROM products1
WHERE price BETWEEN 900 AND 3000;


SELECT * FROM products1
ORDER BY price ASC;


SELECT * FROM products1
ORDER BY price DESC;


SELECT * FROM products1
ORDER BY price DESC
LIMIT 3;


SELECT SUM(price * stock) AS total_stock_value
FROM products1;


SELECT order_id, COUNT(*) AS total_orders
FROM orders1
GROUP BY order_id;


SELECT   product_id, AVG(price) AS avg_price
FROM products1
GROUP BY   product_id;


SELECT   product_id, AVG(price) AS avg_price
FROM products1
GROUP BY   product_id
HAVING AVG(price) > 1000;







