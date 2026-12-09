USE hw3pt2;

SELECT * FROM Employee
WHERE salary > 55000;

SELECT DISTINCT dept_name
FROM Department;

SELECT emp_name, salary
FROM Employee
WHERE dept_id = 20;

SELECT e.emp_name, d.dept_name
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id;

SELECT e.emp_name, e.salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT' and e.salary > 50000;

SELECT d.dept_name
FROM Department d
WHERE d.dept_id IN (
		  SELECT e.dept_id
          FROM Employee e
          WHERE e.salary > 60000
);

SELECT e.emp_name, d.dept_name
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'Sales';

