-- Customer behavior analysis
CREATE TABLE CustomerPurchases (
    customer_id INT,
    customer_name VARCHAR(100),
    purchase_date DATE,
    product_category VARCHAR(50),
    purchase_amount DECIMAL(10,2)
);

-- Query: Customer segmentation based on purchase behavior
SELECT 
    customer_id,
    customer_name,
    COUNT(*) AS total_purchases,
    COUNT(DISTINCT product_category) AS categories_purchased,
    SUM(purchase_amount) AS total_spent,
    AVG(purchase_amount) AS avg_purchase_amount,
    MIN(purchase_date) AS first_purchase,
    MAX(purchase_date) AS last_purchase,
    DATEDIFF(MAX(purchase_date), MIN(purchase_date)) AS customer_lifetime_days,
    CASE 
        WHEN SUM(purchase_amount) > 10000 THEN 'VIP'
        WHEN SUM(purchase_amount) > 5000 THEN 'Gold'
        WHEN SUM(purchase_amount) > 1000 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM CustomerPurchases
GROUP BY customer_id, customer_name
HAVING total_purchases >= 3
ORDER BY total_spent DESC;
