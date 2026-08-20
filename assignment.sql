-- Create departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name TEXT 
);

-- Create students table
CREATE TABLE students (
    id INT PRIMARY KEY,
    name TEXT ,
    age INT,
    department TEXT,
    cgpa INT
);

-- Create courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name TEXT ,
    department TEXT
);

INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Electronics'),
(3, 'Mechanical'),
(4, 'Civil');

INSERT INTO students VALUES
(1, 'Raj', 19, 'Computer Science', 9),
(2, 'Ravi', 20, 'Electronics', 9),
(3, 'Ben', 19, 'Mechanical', 8),
(4, 'Kiran', 20, 'Computer Science', 9),
(5, 'Ramesh', 19, 'Civil', 8),
(6, 'Manish', 20, 'Electronics', 8),
(7, 'Suresh', 19, 'Mechanical', 8),
(8, 'Sooraj', 20, 'Computer Science', 9),
(9, 'Adi', 19, 'Civil', 8),
(10, 'Hari', 20, 'Electronics', 9);

INSERT INTO courses VALUES
(101, 'Python Programming', 'Computer Science'),
(102, 'Database Management', 'Computer Science'),
(103, 'Digital Electronics', 'Electronics'),
(104, 'Engineering Mechanics', 'Mechanical'),
(105, 'Structural Engineering', 'Civil');

-- Retrieve all columns for all students
SELECT * FROM students;

-- Retrieve only student names and CGPAs
SELECT name, cgpa FROM students;

-- Students having CGPA greater than 8.0
SELECT * FROM students
WHERE cgpa > 8;

-- Count total students
SELECT COUNT(*) AS total_students
FROM students;

-- Calculate average CGPA
SELECT AVG(cgpa) AS average_cgpa
FROM students;

-- Find highest CGPA
SELECT MAX(cgpa) AS highest_cgpa
FROM students;

-- Find lowest CGPA
SELECT MIN(cgpa) AS lowest_cgpa
FROM students;

-- Find sum of all CGPAs
SELECT SUM(cgpa) AS total_cgpa
FROM students;

--group by department
SELECT department, 
COUNT(*) AS student_count FROM students
GROUP BY department;

--cgpa average
SELECT department, 
AVG(cgpa) AS average_cgpa FROM students
GROUP BY department;

--display all tables
SELECT * FROM departments;

SELECT * FROM students;

SELECT * FROM courses;

--Aggregate functions are used to perform calculations on multiple rows of data.
--COUNT() is used to find the total number of students.
--AVG() calculates the average CGPA of students.
--MAX() finds the highest CGPA.
--MIN() finds the lowest CGPA.
--SUM() calculates the total of CGPA values.
--GROUP BY is used to group students according to their department here.