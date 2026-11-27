-- ==================================================
-- PROJECT: STUDENT DATA ANALYSIS USING SQL
-- DATABASE: MySQL
-- ==================================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS student_analysis_new;

USE student_analysis_new;

-- STEP 2: CREATE STUDENTS TABLE

DROP TABLE IF EXISTS students;

CREATE TABLE students (
student_id INT PRIMARY KEY,
student_name VARCHAR(50) NOT NULL,
department VARCHAR(30),
age INT,
marks INT
);

-- STEP 3: INSERT STUDENT DATA

INSERT INTO students
(student_id, student_name, department, age, marks)
VALUES
(1, 'Arun', 'ECE', 21, 85),
(2, 'Priya', 'CSE', 20, 92),
(3, 'Karthik', 'ECE', 21, 67),
(4, 'Divya', 'IT', 20, 78),
(5, 'Rahul', 'CSE', 22, 45),
(6, 'Sneha', 'IT', 21, 88),
(7, 'Vijay', 'ECE', 22, 56),
(8, 'Meena', 'CSE', 20, 73),
(9, 'Ajay', 'IT', 21, 39),
(10, 'Nisha', 'ECE', 20, 95);

-- ==================================================
-- STEP 4: DISPLAY ALL STUDENTS
-- ==================================================

SELECT *
FROM students;

-- ==================================================
-- STEP 5: FIND STUDENTS WHO PASSED
-- PASS MARK = 50
-- ==================================================

SELECT *
FROM students
WHERE marks >= 50;

-- ==================================================
-- STEP 6: FIND STUDENTS WHO FAILED
-- ==================================================

SELECT *
FROM students
WHERE marks < 50;

-- ==================================================
-- STEP 7: FIND THE HIGHEST MARK
-- ==================================================

SELECT MAX(marks) AS highest_marks
FROM students;

-- ==================================================
-- STEP 8: FIND THE LOWEST MARK
-- ==================================================

SELECT MIN(marks) AS lowest_marks
FROM students;

-- ==================================================
-- STEP 9: CALCULATE THE AVERAGE MARK
-- ==================================================

SELECT ROUND(AVG(marks), 2) AS average_marks
FROM students;

-- ==================================================
-- STEP 10: CALCULATE TOTAL STUDENTS
-- ==================================================

SELECT COUNT(*) AS total_students
FROM students;

-- ==================================================
-- STEP 11: DISPLAY STUDENTS IN RANKING ORDER
-- ==================================================

SELECT
student_id,
student_name,
department,
marks
FROM students
ORDER BY marks DESC;

-- ==================================================
-- STEP 12: FIND THE TOP 3 STUDENTS
-- ==================================================

SELECT
student_name,
department,
marks
FROM students
ORDER BY marks DESC
LIMIT 3;

-- ==================================================
-- STEP 13: DEPARTMENT-WISE STUDENT COUNT
-- ==================================================

SELECT
department,
COUNT(*) AS total_students
FROM students
GROUP BY department
ORDER BY total_students DESC;

-- ==================================================
-- STEP 14: DEPARTMENT-WISE AVERAGE MARKS
-- ==================================================

SELECT
department,
ROUND(AVG(marks), 2) AS average_marks
FROM students
GROUP BY department
ORDER BY average_marks DESC;

-- ==================================================
-- STEP 15: DEPARTMENT-WISE HIGHEST MARKS
-- ==================================================

SELECT
department,
MAX(marks) AS highest_marks
FROM students
GROUP BY department;

-- ==================================================
-- STEP 16: COUNT PASS AND FAIL STUDENTS
-- ==================================================

SELECT
CASE
WHEN marks >= 50 THEN 'Pass'
ELSE 'Fail'
END AS result,
COUNT(*) AS total_students
FROM students
GROUP BY result;

-- ==================================================
-- STEP 17: ASSIGN GRADES
-- ==================================================

SELECT
student_name,
marks,
CASE
WHEN marks >= 90 THEN 'A+'
WHEN marks >= 80 THEN 'A'
WHEN marks >= 70 THEN 'B'
WHEN marks >= 60 THEN 'C'
WHEN marks >= 50 THEN 'D'
ELSE 'F'
END AS grade
FROM students
ORDER BY marks DESC;

-- ==================================================
-- STEP 18: FIND STUDENTS SCORING ABOVE AVERAGE
-- ==================================================

SELECT
student_name,
department,
marks
FROM students
WHERE marks > (
SELECT AVG(marks)
FROM students
)
ORDER BY marks DESC;

-- ==================================================
-- STEP 19: DEPARTMENT-WISE PASS COUNT
-- ==================================================

SELECT
department,
COUNT(*) AS total_students,
SUM(CASE WHEN marks >= 50 THEN 1 ELSE 0 END) AS passed,
SUM(CASE WHEN marks < 50 THEN 1 ELSE 0 END) AS failed
FROM students
GROUP BY department
ORDER BY department;

-- ==================================================
-- STEP 20: FINAL STUDENT PERFORMANCE REPORT
-- ==================================================

SELECT
student_id,
student_name,
department,
age,
marks,
CASE
WHEN marks >= 90 THEN 'A+'
WHEN marks >= 80 THEN 'A'
WHEN marks >= 70 THEN 'B'
WHEN marks >= 60 THEN 'C'
WHEN marks >= 50 THEN 'D'
ELSE 'F'
END AS grade,
CASE
WHEN marks >= 50 THEN 'Pass'
ELSE 'Fail'
END AS result
FROM students
ORDER BY marks DESC;

-- ==================================================
-- END OF PROJECT
-- ==================================================
