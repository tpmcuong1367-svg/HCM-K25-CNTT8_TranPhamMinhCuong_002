CREATE DATABASE hackathon;
USE hackathon;


CREATE TABLE Category(
       category_id VARCHAR(10) PRIMARY KEY,
       category_name VARCHAR(100) UNIQUE,
       description TEXT
);

CREATE TABLE Product(
       product_id VARCHAR(10) PRIMARY KEY,
       product_name VARCHAR(150),
       price DECIMAL(10, 2),
       status VARCHAR(50) DEFAULT 'Avail',
       category_id VARCHAR(10),
       FOREIGN KEY (category_id) REFERENCES Category (category_id)
);

CREATE TABLE Orders(
      order_id INT PRIMARY KEY AUTO_INCREMENT,
      order_date DATETIME,
      total_amount DECIMAL(15, 2),
      customer_name VARCHAR(100)
);


CREATE TABLE Order_detail(
       detail_id INT PRIMARY KEY AUTO_INCREMENT,
       order_id INT,
       product_id VARCHAR(10),
       quantity INT,
       subtotal DECIMAL(12,2),
       FOREIGN KEY (order_id) REFERENCES Orders(order_id),
	   FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Category
VALUES ('C01', 'Coffee', 'All types of coffee beans and brews'),
       ('C02', 'Tea & Fruit', 'Fresh fruit juices and tea'),
       ('C03', 'Bakery', 'Cakes and pastries');
       
INSERT INTO Product
VALUES ('P001', 'Espresso', 35000.00, 'Available', 'C01'),
       ('P002', 'Matcha Latte', 45000.00, 'Available', 'C02'),
       ('P003', 'Tiramisu', 55000.00, 'Available', 'C03'),
       ('P004', 'Cold Brew', 50000.00, 'Out of Stock', 'C01'),
       ('P005', 'Croissant', 30000.00, 'Available', 'C03');
       
INSERT INTO Orders (order_date, total_amount, customer_name)
VALUES ('2025-01-01 08:30:00', 80000.00, 'Mr.An'),
       ('2025-01-01 09:15:00', 45000.00, 'Ms.Hoa'),
       ('2025-01-02 14:00:00', 140000.00, 'Mr.Binh'),
       ('2025-01-03 10:00:00', 35000.00, 'Anonymous'),
       ('2025-01-03 11:20:00', 90000.00, 'Ms.Lan');
       
INSERT INTO Order_detail (order_id, product_id, quantity, subtotal)
VALUES (1, 'P001', 1, 35000.00),
       (1, 'P004', 1, 50000.00),
       (3, 'P002', 3, 135000.00),
       (3, 'P001', 2, 70000.00),
       (5, 'P003', 2, 110000.00);
       
UPDATE Product SET status = 'Available' WHERE product_id = 'P004';     
UPDATE Product SET price = price * 1.1 WHERE product_id = 'C03';

-- DELETE FROM Order_detail WHERE quantity = 0 OR subtotal < 50000;

SELECT product_id, product_name, price 
FROM Product 
WHERE price >= 40000 AND status = 'Available';

SELECT order_id, order_date, customer_name 
FROM Orders 
WHERE customer_name LIKE 'M%';

SELECT product_name, price 
FROM Product 
ORDER BY price DESC;

SELECT * FROM Orders 
ORDER BY order_date DESC 
LIMIT 3;

SELECT * FROM Product 
LIMIT 3 OFFSET 2;

SELECT p.product_name, p.price, c.category_name
FROM Product p
JOIN Category c ON p.category_id = c.category_id;

SELECT c.category_name, p.product_name
FROM Category c
LEFT JOIN Product p ON c.category_id = p.category_id;

SELECT DATE(order_date) AS sales_date, SUM(total_amount) AS daily_revenue
FROM Orders
GROUP BY DATE(order_date);

SELECT order_id
FROM Order_detail
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;