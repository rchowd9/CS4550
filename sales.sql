-- Sample schema for sales analysis
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sale_date DATE,
    quantity INT,
    unit_price DECIMAL(10,2)
);

-- Query: Monthly sales summary by category
SELECT 
    YEAR(sale_date) AS year,
    MONTH(sale_date) AS month,
    category,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * unit_price) AS total_revenue,
    AVG(quantity * unit_price) AS avg_transaction_value,
    MIN(unit_price) AS min_price,
    MAX(unit_price) AS max_price
FROM Sales
GROUP BY YEAR(sale_date), MONTH(sale_date), category
HAVING total_revenue > 1000
ORDER BY year DESC, month DESC, total_revenue DESC;
