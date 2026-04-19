CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    age INT,
    country VARCHAR(255)
);

INSERT INTO customers (id, name, age, country)
VALUES
(1, 'John', 25, 'USA'),
(2, 'Alice', 30, 'UK'),
(3, 'Bob', 35, 'USA'),
(4, 'Emma', 20, 'Canada'),
(5, 'Michael', 40, 'UK'),
(6, 'Sophia', 28, 'USA'),
(7, 'William', 38, 'Canada'),
(8, 'Olivia', 22, 'UK'),
(9, 'James', 45, 'USA'),
(10, 'Ava', 32, 'Canada');

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO orders (id, customer_id, order_date, total)
VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 200.00),
(3, 2, '2022-02-01', 50.00),
(4, 3, '2022-03-01', 150.00),
(5, 4, '2022-04-01', 250.00),
(6, 5, '2022-05-01', 300.00),
(7, 6, '2022-06-01', 400.00),
(8, 7, '2022-07-01', 500.00),
(9, 8, '2022-08-01', 600.00),
(10, 9, '2022-09-01', 700.00),
(11, 10, '2022-10-01', 800.00),
(12, 1, '2022-11-01', 900.00),
(13, 2, '2022-12-01', 1000.00);

SELECT 
    c.name, 
    c.country, 
    o.order_date, 
    o.total,
    ROW_NUMBER() OVER (PARTITION BY c.country ORDER BY o.total DESC) AS row_num
FROM 
    customers c
JOIN 
    orders o ON c.id = o.customer_id
WHERE 
    c.country IN ('USA', 'UK', 'Canada')
ORDER BY 
    c.country, 
    row_num;

SELECT 
    c.name, 
    c.country, 
    o.order_date, 
    o.total,
    ROW_NUMBER() OVER (PARTITION BY c.country ORDER BY o.total DESC) AS row_num
FROM 
    customers c
JOIN 
    orders o ON c.id = o.customer_id
WHERE 
    c.country IN ('USA', 'UK', 'Canada')
    AND o.total > (SELECT AVG(total) FROM orders)
ORDER BY 
    c.country, 
    row_num;

SELECT 
    c.name, 
    c.country, 
    o.order_date, 
    o.total,
    ROW_NUMBER() OVER (PARTITION BY c.country ORDER BY o.total DESC) AS row_num
FROM 
    customers c
JOIN 
    orders o ON c.id = o.customer_id
WHERE 
    c.country IN ('USA', 'UK', 'Canada')
    AND o.total > (SELECT AVG(total) FROM orders)
    AND c.age > (SELECT AVG(age) FROM customers)
ORDER BY 
    c.country, 
    row_num;

SELECT 
    c.name, 
    c.country, 
    o.order_date, 
    o.total,
    ROW_NUMBER() OVER (PARTITION BY c.country ORDER BY o.total DESC) AS row_num
FROM 
    customers c
JOIN 
    orders o ON c.id = o.customer_id
WHERE 
    c.country IN ('USA', 'UK', 'Canada')
    AND o.total > (SELECT AVG(total) FROM orders)
    AND c.age > (SELECT AVG(age) FROM customers)
    AND o.order_date > (SELECT MIN(order_date) FROM orders)
ORDER BY 
    c.country, 
    row_num;