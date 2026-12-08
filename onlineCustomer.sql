-- Combining data from multiple customer tables
CREATE TABLE OnlineCustomers (
    customer_id INT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    source VARCHAR(20) DEFAULT 'Online'
);

CREATE TABLE StoreCustomers (
    customer_id INT,
    customer_name VARCHAR(100),
    phone VARCHAR(20),
    source VARCHAR(20) DEFAULT 'Store'
);

-- Query: Get all customers from both sources (no duplicates)
SELECT customer_id, customer_name, email AS contact, source
FROM OnlineCustomers
UNION
SELECT customer_id, customer_name, phone AS contact, source
FROM StoreCustomers
ORDER BY customer_name;

-- Query: Get all customers including duplicates
SELECT customer_id, customer_name, source
FROM OnlineCustomers
UNION ALL
SELECT customer_id, customer_name, source
FROM StoreCustomers;
