-- “1. Show each student and the course they enrolled in.” 

SELECT 
	s.name AS student_name,
	c.course_name,
    e.enrollment_date
FROM Enrollments_table e
JOIN Students_Table s
	ON e.student_id = s.id
JOIN Courses_Table c
    ON e.course_id = c.course_id;

-- "2.How many students are enrolled in each course?"

SELECT 
 c.course_name,
 COUNT(e.student_id) AS total_students
 FROM Enrollments_table e
JOIN Courses_Table c
 ON e.course_id = c.course_id
 GROUP BY c.course_name;
 
 -- ''3.Find which course is most popular (highest enrollment) using''
 
 
 SELECT 
    c.course_id,
    c.course_name,
    COUNT(e.student_id) AS total_enrollments
FROM Courses_Table c
JOIN Enrollments_table e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_enrollments DESC
LIMIT 2;
