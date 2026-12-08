-- Employee table with manager reference
CREATE TABLE EmployeeHierarchy (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES EmployeeHierarchy(emp_id)
);

-- Query: Show each employee with their manager's name
SELECT 
    e.emp_name AS employee,
    COALESCE(m.emp_name, 'No Manager') AS manager
FROM EmployeeHierarchy e
LEFT JOIN EmployeeHierarchy m ON e.manager_id = m.emp_id
ORDER BY manager, employee;
