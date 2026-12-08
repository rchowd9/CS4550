-- Schema for products and orders
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE OrderItems (
    order_id INT,
    product_id INT,
    quantity INT
);

-- Query: Find products that have never been ordered
SELECT p.product_id, p.product_name, p.category, p.price
FROM Products p
WHERE NOT EXISTS (
    SELECT 1 FROM OrderItems oi 
    WHERE oi.product_id = p.product_id
);

-- Alternative using LEFT JOIN
SELECT p.product_id, p.product_name, p.category, p.price
FROM Products p
LEFT JOIN OrderItems oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
