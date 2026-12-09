CREATE DATABASE hw3;
USE hw3;

CREATE TABLE Supplier (
    supplier_id INTEGER PRIMARY KEY,
    s_name VARCHAR(50) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE Product (
    id INTEGER PRIMARY KEY,
    pname VARCHAR(50) NOT NULL,
    price NUMERIC(5, 2), -- 5 total digits, 2 after the decimal
    category VARCHAR(50),
    supplier_id INTEGER,
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

INSERT INTO Supplier (supplier_id, s_name, country) VALUES
(101, 'AA', 'United States'),
(102, 'BB', 'United Kingdom'),
(103, 'CC', 'Mexico'),
(104, 'DD', 'United States');

INSERT INTO Product (id, pname, price, category, supplier_id) VALUES
(1, 'A', 10.99, 'Electronics', 101),
(2, 'B', 20.00, 'Clothing', 101),
(3, 'C', 50.00, 'Home', 102),
(4, 'D', 25.50, 'Clothing', 102),
(5, 'E', 15.75, 'Electronics', 102),
(6, 'F', 15.00, 'Beauty', 102),
(7, 'G', 7.99, 'Beauty', 103);

SELECT * FROM product
WHERE price > 10;

SELECT DISTINCT country
FROM supplier;

SELECT DISTINCT category
FROM Product
WHERE supplier_id = 102;

SELECT s.s_name, p.pname, p.category, p.price, s.country
FROM supplier s
JOIN Product p ON s.supplier_id = p.supplier_id;

SELECT s.supplier_id, s.s_name, s.country
FROM supplier s
JOIN Product p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_id, s.s_name, s.country
HAVING COUNT(DISTINCT p.category) = (
	SELECT COUNT(DISTINCT category) FROM Product
);

SELECT p.pname, s.s_name
FROM Product p
JOIN Supplier s ON s.supplier_id = p.supplier_id
WHERE p.price > 20 AND s.country = 'United States';

SELECT s.s_name
FROM Product p
JOIN Supplier s ON p.supplier_id = s.supplier_id
WHERE p.category = 'Electronics';

SELECT p.pname, p.price, s.s_name, s.country, s.supplier_id, p.supplier_id
FROM Product p, Supplier s
WHERE p.supplier_id = s.supplier_id
AND s.country = 'United Kingdom';