-- ===========================================================
-- SQL SCRIPT:
-- ===========================================================

-- Clean up existing tables
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS family_tree;
DROP TABLE IF EXISTS tree_structure;
DROP TABLE IF EXISTS sample_dates;
DROP TABLE IF EXISTS series_values;
DROP TABLE IF EXISTS months_reference;
DROP TABLE IF EXISTS powers_reference;

-- ===========================================================
-- 1. EMPLOYEES TABLE
-- Used for: Employee Hierarchy, Managers/Subordinates queries
-- ===========================================================

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  manager_id INT NULL
);

-- Example Data
INSERT INTO employees (emp_id, emp_name, manager_id) VALUES
(1, 'Alice', NULL),
(2, 'Bob', 1),
(3, 'Charlie', 1),
(4, 'David', 2),
(5, 'Eva', 3),
(6, 'Frank', 1),
(7, 'Grace', 5),
(8, 'Hannah', 6);

-- ===========================================================
-- 2. FAMILY_TREE TABLE
-- Used for: Ancestors and Descendants problems
-- ===========================================================

CREATE TABLE family_tree (
  person_id INT PRIMARY KEY,
  ancestor_id INT NULL,
  generation INT
);

INSERT INTO family_tree (person_id, ancestor_id, generation) VALUES
(1, NULL, 0),
(2, 1, 1),
(3, 1, 1),
(4, 2, 2),
(5, 2, 3),
(6, 3, 3),
(7, 5, 4);

-- ===========================================================
-- 3. TREE_STRUCTURE TABLE
-- Used for: Hierarchical Data / File System structure
-- ===========================================================

CREATE TABLE tree_structure (
  node_id INT PRIMARY KEY,
  parent_id INT NULL,
  node_name VARCHAR(50)
);

INSERT INTO tree_structure (node_id, parent_id, node_name) VALUES
(1, NULL, 'Root'),
(2, 1, 'Documents'),
(3, 1, 'Downloads'),
(4, 2, 'Reports'),
(5, 2, 'Letters'),
(6, 4, '2025'),
(7, 3, 'Images');

-- ===========================================================
-- 4. SAMPLE_DATES TABLE
-- Used for: Date Range Generation queries
-- ===========================================================

CREATE TABLE sample_dates (
  start_date DATE,
  end_date DATE
);

INSERT INTO sample_dates (start_date, end_date) VALUES
('2025-01-01', '2025-01-07'),
('2025-02-01', '2025-02-05');

-- ===========================================================
-- 5. SERIES_VALUES TABLE
-- Used for: Sum of Series problem
-- ===========================================================

CREATE TABLE series_values (
  value INT
);

INSERT INTO series_values (value) VALUES
(1), (2), (3), (4), (5);

-- ===========================================================
-- 6. MONTHS_REFERENCE TABLE
-- Used for: Calendar Months Generation problem
-- ===========================================================

CREATE TABLE months_reference (
  month_num INT PRIMARY KEY,
  month_name VARCHAR(15)
);

INSERT INTO months_reference (month_num, month_name) VALUES
(1, 'January'),
(2, 'February'),
(3, 'March'),
(4, 'April'),
(5, 'May'),
(6, 'June'),
(7, 'July'),
(8, 'August'),
(9, 'September'),
(10, 'October'),
(11, 'November'),
(12, 'December');

-- ===========================================================
-- 7. POWERS_REFERENCE TABLE
-- Used for: Powers of 2 or numeric sequence checks
-- ===========================================================

CREATE TABLE powers_reference (
  exponent INT PRIMARY KEY,
  value BIGINT
);

INSERT INTO powers_reference (exponent, value) VALUES
(0, 1),
(1, 2),
(2, 4),
(3, 8),
(4, 16),
(5, 32),
(6, 64),
(7, 128),
(8, 256),
(9, 512);

-- ===========================================================
-- DONE
-- ===========================================================


-- Quick sanity checks
SELECT * FROM employees;
SELECT * FROM family_tree;
SELECT * FROM tree_structure;
SELECT * FROM sample_dates;
SELECT * FROM series_values;
SELECT * FROM months_reference;
SELECT * FROM powers_reference;
