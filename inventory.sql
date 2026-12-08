-- Inventory analysis
CREATE TABLE Inventory (
    product_id INT,
    warehouse VARCHAR(50),
    quantity_on_hand INT,
    reorder_level INT,
    unit_cost DECIMAL(10,2),
    last_updated DATE
);

-- Query: Inventory summary by warehouse with reorder alerts
SELECT 
    warehouse,
    COUNT(DISTINCT product_id) AS total_products,
    SUM(quantity_on_hand) AS total_units,
    SUM(quantity_on_hand * unit_cost) AS inventory_value,
    AVG(quantity_on_hand) AS avg_stock_level,
    COUNT(CASE WHEN quantity_on_hand <= reorder_level THEN 1 END) AS products_to_reorder,
    SUM(CASE WHEN quantity_on_hand <= reorder_level 
        THEN (reorder_level - quantity_on_hand) * unit_cost 
        ELSE 0 END) AS reorder_cost
FROM Inventory
GROUP BY warehouse
ORDER BY inventory_value DESC;
