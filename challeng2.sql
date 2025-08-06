create database university;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    major VARCHAR(100)
);

CREATE TABLE Professors (
    professor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT,
    professor_id INT,
    FOREIGN KEY (professor_id) REFERENCES Professors(professor_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade CHAR(1),  -- Expected values: A, B, C, D, F, etc.
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


INSERT INTO Students (student_id, first_name, last_name, major) VALUES
(1, 'Grace', 'Garcia', 'Biology'),
(2, 'David', 'Garcia', 'Computer Science'),
(3, 'Eve', 'Smith', 'Computer Science'),
(4, 'Carol', 'Williams', 'Physics'),
(5, 'Grace', 'Garcia', 'Physics'),
(6, 'Frank', 'Williams', 'Mathematics'),
(7, 'Carol', 'Rodriguez', 'Biology'),
(8, 'Carol', 'Rodriguez', 'Computer Science'),
(9, 'Frank', 'Rodriguez', 'Mathematics'),
(10, 'Frank', 'Rodriguez', 'Computer Science'),
(11, 'Frank', 'Miller', 'Biology'),
(12, 'Carol', 'Williams', 'Economics'),
(13, 'Grace', 'Johnson', 'Computer Science'),
(14, 'David', 'Smith', 'Mathematics'),
(15, 'Carol', 'Rodriguez', 'Physics'),
(16, 'Alice', 'Smith', 'Physics'),
(17, 'Alice', 'Rodriguez', 'Mathematics'),
(18, 'Frank', 'Davis', 'Mathematics'),
(19, 'David', 'Rodriguez', 'Biology'),
(20, 'Grace', 'Martinez', 'Biology');

INSERT INTO Professors (professor_id, first_name, last_name, department) VALUES
(1, 'David', 'Rodriguez', 'Physics'),
(2, 'Carol', 'Johnson', 'Biology'),
(3, 'David', 'Brown', 'Biology'),
(4, 'Carol', 'Brown', 'Math'),
(5, 'Bob', 'Rodriguez', 'Biology'),
(6, 'Jane', 'Martinez', 'Physics'),
(7, 'Grace', 'Rodriguez', 'Biology'),
(8, 'John', 'Garcia', 'Biology'),
(9, 'Eve', 'Brown', 'Biology'),
(10, 'David', 'Garcia', 'CS'),
(11, 'David', 'Rodriguez', 'Math'),
(12, 'Frank', 'Williams', 'Math'),
(13, 'Alice', 'Brown', 'Economics'),
(14, 'Frank', 'Rodriguez', 'CS'),
(15, 'Jane', 'Rodriguez', 'Physics'),
(16, 'Eve', 'Smith', 'Economics'),
(17, 'Carol', 'Brown', 'Biology'),
(18, 'Alice', 'Davis', 'Physics'),
(19, 'Grace', 'Williams', 'CS'),
(20, 'Jane', 'Rodriguez', 'Math');

INSERT INTO Courses (course_id, course_name, credits, professor_id) VALUES
(1, 'Database Systems', 4, 18),
(2, 'Linear Algebra', 4, 14),
(3, 'Database Systems', 4, 10),
(4, 'Operating Systems', 4, 1),
(5, 'Physics I', 3, 2),
(6, 'Database Systems', 3, 8),
(7, 'Linear Algebra', 5, 15),
(8, 'Database Systems', 5, 1),
(9, 'Physics I', 5, 8),
(10, 'Macroeconomics', 4, 10),
(11, 'Genetics', 2, 20),
(12, 'Calculus', 2, 6),
(13, 'Macroeconomics', 2, 17),
(14, 'Operating Systems', 5, 1),
(15, 'Genetics', 3, 1),
(16, 'Data Structures', 5, 3),
(17, 'Database Systems', 2, 14),
(18, 'Calculus', 4, 11),
(19, 'Data Structures', 3, 2),
(20, 'Data Structures', 2, 20);


INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1, 7, 13, '2024-06-23', 'D'),
(2, 4, 4, '2024-01-26', 'D'),
(3, 2, 1, '2024-06-15', 'B'),
(4, 4, 10, '2024-01-29', 'B'),
(5, 3, 3, '2024-06-04', 'B'),
(6, 2, 7, '2024-01-26', 'F'),
(7, 5, 17, '2024-06-17', 'A'),
(8, 2, 2, '2024-05-16', 'A'),
(9, 14, 20, '2024-06-13', 'B'),
(10, 18, 18, '2024-01-15', 'C'),
(11, 13, 12, '2024-06-18', 'C'),
(12, 10, 15, '2024-01-28', 'C'),
(13, 7, 5, '2024-06-25', 'D'),
(14, 6, 6, '2024-02-18', 'B'),
(15, 11, 8, '2024-01-01', 'D'),
(16, 5, 19, '2024-04-18', 'A'),
(17, 9, 9, '2024-03-10', 'B'),
(18, 1, 14, '2024-06-20', 'D'),
(19, 12, 11, '2024-06-26', 'D'),
(20, 6, 16, '2024-06-30', 'D');

select * from Students;
select * from Professors;
select * from Courses;
select * from Enrollments;

SELECT 
	s.student_id,
    s.first_name AS student_name
FROM 
    Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE 
    c.course_name = 'Database Systems';

SELECT 
    p.first_name,
    p.last_name,
    COUNT(e.student_id) AS total_students
FROM 
    Professors p
JOIN Courses c ON p.professor_id = c.professor_id
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY 
    p.professor_id, p.first_name, p.last_name
ORDER BY 
    total_students DESC
LIMIT 1;

SELECT 
    s.student_id,
    s.first_name,
    s.last_name,
    ROUND(AVG(
        CASE 
            WHEN e.grade = 'A' THEN 4
            WHEN e.grade = 'B' THEN 3
            WHEN e.grade = 'C' THEN 2
            WHEN e.grade = 'D' THEN 1
            WHEN e.grade = 'F' THEN 0
            ELSE NULL
        END
    ), 2) AS GPA
FROM 
    Students s
JOIN 
    Enrollments e ON s.student_id = e.student_id
WHERE 
    s.student_id = 10
GROUP BY 
    s.student_id, s.first_name, s.last_name;

SELECT 
    c.course_name
FROM 
    Courses c
LEFT JOIN 
    Enrollments e ON c.course_id = e.course_id
WHERE 
    e.course_id IS NULL;
    
SELECT 
    s.major,
    COUNT(e.enrollment_id) AS total_enrollments
FROM 
    Students s
JOIN 
    Enrollments e ON s.student_id = e.student_id
GROUP BY 
    s.major
ORDER BY 
    total_enrollments DESC
LIMIT 3;

