-- Grade analysis example
CREATE TABLE StudentGrades (
    student_id INT,
    course_name VARCHAR(100),
    grade DECIMAL(5,2),
    semester VARCHAR(20)
);

-- Query: Course statistics with grade distribution
SELECT 
    course_name,
    COUNT(DISTINCT student_id) AS num_students,
    AVG(grade) AS avg_grade,
    MIN(grade) AS min_grade,
    MAX(grade) AS max_grade,
    STDDEV(grade) AS grade_std_dev,
    SUM(CASE WHEN grade >= 90 THEN 1 ELSE 0 END) AS A_count,
    SUM(CASE WHEN grade >= 80 AND grade < 90 THEN 1 ELSE 0 END) AS B_count,
    SUM(CASE WHEN grade >= 70 AND grade < 80 THEN 1 ELSE 0 END) AS C_count,
    SUM(CASE WHEN grade < 70 THEN 1 ELSE 0 END) AS below_C_count
FROM StudentGrades
GROUP BY course_name
HAVING num_students >= 10
ORDER BY avg_grade DESC;
