USE l3;

WITH RECURSIVE R AS (

    SELECT 1 as n
    
    UNION ALL
    
    SELECT n + 1 AS n 
    FROM R 
    WHERE n < 10 
)
SELECT * FROM R;

WITH RECURSIVE subordinates AS (

    SELECT
        emp_id,
        emp_name,
        manager_id
        
	FROM
		employees
	WHERE
		 manager_id = 1
	
    UNION ALL
    
    SELECT
		e.emp_id,
        e.emp_name,
        e.manager_id
	FROM
		employees e
	INNER JOIN
		subordinates s ON e.manager_id = s.emp_id
)
SELECT
	emp_name
FROM
	subordinates;
    
WITH RECURSIVE DateSeries AS (
	SELECT DATE '2025-01-01' AS cal_date
    
    UNION ALL
    
    SELECT
		DATE_ADD(cal_date, INTERVAL 1 DAY)
	FROM
		DateSeries
	WHERE
		cal_date < '2025-01-07'
)
SELECT
	cal_date
FROM
	DateSeries;
    
WITH RECURSIVE managers AS (
	
    SELECT
		e.emp_id,
        e.emp_name,
        e.manager_id
	FROM
		employees e
	WHERE
		e.emp_id = 4
        
	UNION ALL
    
    SELECT
		m.emp_id,
        m.emp_name,
        m.manager_id
	FROM
		employees m
	INNER JOIN
		managers s on m.emp_id = s.manager_id
	WHERE
		m.manager_id IS NOT NULL
	
)
SELECT
	m.emp_name
FROM
	managers m
WHERE
	m.emp_id != 4;
    
WITH RECURSIVE fibonacci AS (

	SELECT 
		1 AS n,
        1 as fib_prev,
        1 as fib_curr
		
    
    UNION ALL
    
    SELECT 
		n + 1,
        fib_curr,
        fib_prev + fib_curr
        
    FROM 
		fibonacci
    
    WHERE n < 10
    
)
SELECT fib_curr
FROM fibonacci;

SELECT month_name
FROM months_reference
ORDER BY month_num;

WITH RECURSIVE EmployeeStructure AS (

	SELECT
		emp_id,
        emp_name,
        manager_id,
        0 AS level
	FROM
		employees
	WHERE
		emp_id = 1
        
	UNION ALL
    
    SELECT
		e.emp_id,
        e.emp_name,
        e.manager_id,
        s.level + 1 AS level
	FROM
		employees e
	INNER JOIN
		EmployeeStructure s ON e.manager_id = s.emp_id
)
SELECT
	emp_name,
    manager_id
FROM
	EmployeeStructure;
    
SELECT 
	SUM(value) AS total_sum
FROM
	series_values;

WITH RECURSIVE ancestor AS (
	SELECT
		person_id,
        ancestor_id,
        generation
        
	FROM
		family_tree
	WHERE
		person_id = 4
        
	UNION ALL
    
    SELECT
		a.person_id,
        a.ancestor_id,
        a.generation
	FROM
		family_tree a
        
	INNER JOIN
		ancestor s ON a.person_id = s.ancestor_id
	WHERE
		s.ancestor_id IS NOT NULL
        
)
SELECT
	person_id
FROM
	ancestor
WHERE
	person_id != 4;
    
SELECT value
FROM powers_reference
ORDER BY exponent;

WITH RECURSIVE descChain AS (
	SELECT
		person_id
	FROM
		family_tree
	WHERE
		person_id = 1
        
	UNION ALL
    
    SELECT
		d.person_id
	FROM
		family_tree d
        
	INNER JOIN
		descChain s ON d.ancestor_id = s.person_id
)
	SELECT
		person_id
	FROM
		descChain
	WHERE
		person_id != 1;

WITH RECURSIVE treetravers AS (
	SELECT
		node_id,
        parent_id,
        node_name,
        0 AS level
	FROM
		tree_structure
	WHERE
		node_id = 1
        
	UNION ALL
    
    SELECT
		e.node_id,
        e.parent_id,
        e.node_name,
        s.level + 1
        
	FROM
		tree_structure e
	INNER JOIN
		treetravers s ON e.parent_id = s.node_id
)
SELECT
	level,
    node_id,
    parent_id,
    node_name
FROM
	treetravers
ORDER BY
	level,
    parent_id,
    node_id;
    
WITH RECURSIVE fib AS (
	SELECT
		1 as n,
        1 as fib_prev,
        1 as fib_curr
        
	UNION ALL
    
    SELECT
		n + 1,
        fib_curr,
        fib_prev + fib_curr
	FROM
		fib
	WHERE
		n <= 10
)
SELECT
	fib_curr AS nth_fib_num
FROM
	fib
WHERE
	n = 11;