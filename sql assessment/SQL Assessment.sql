create database assessment;
USE ASSESSMENT;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(50),
    registration_date DATE
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    subject VARCHAR(50),
    level VARCHAR(50)
);

CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE progress (
    student_id INT,
    course_id INT,
    completed_percent INT,
    last_accessed DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id) REFERENCES enrollments(student_id, course_id)
);

-- Insert into students table (30 records)
INSERT INTO students (student_id, name, country, registration_date) VALUES
(1, 'John Smith', 'USA', '2023-01-15'),
(2, 'Emma Johnson', 'UK', '2023-02-10'),
(3, 'Aarav Patel', 'India', '2023-03-05'),
(4, 'Sophie Brown', 'Australia', '2023-04-20'),
(5, 'Liam Garcia', 'Canada', '2023-05-12'),
(6, 'Olivia Martinez', 'USA', '2023-06-08'),
(7, 'Noah Lee', 'South Korea', '2023-07-01'),
(8, 'Isabella Kim', 'USA', '2023-08-15'),
(9, 'Ethan Nguyen', 'Vietnam', '2023-09-10'),
(10, 'Mia Chen', 'China', '2023-10-05'),
(11, 'Alexander Wong', 'Singapore', '2023-11-20'),
(12, 'Ava Gupta', 'India', '2023-12-12'),
(13, 'William Taylor', 'UK', '2024-01-18'),
(14, 'Sofia Rodriguez', 'Spain', '2024-02-25'),
(15, 'James Wilson', 'USA', '2024-03-15'),
(16, 'Charlotte Davis', 'Canada', '2024-04-10'),
(17, 'Amir Khan', 'Pakistan', '2024-05-05'),
(18, 'Lucas Silva', 'Brazil', '2024-06-01'),
(19, 'Chloe Park', 'South Korea', '2024-07-20'),
(20, 'Daniel Lim', 'Malaysia', '2024-08-15'),
(21, 'Emily Adams', 'Australia', '2024-09-10'),
(22, 'Michael Brown', 'USA', '2024-10-05'),
(23, 'Sarah Ali', 'UAE', '2024-11-01'),
(24, 'David Kumar', 'India', '2024-12-15'),
(25, 'Lily Evans', 'UK', '2025-01-10'),
(26, 'Gabriel Costa', 'Portugal', '2025-02-05'),
(27, 'Zoe Tanaka', 'Japan', '2025-03-01'),
(28, 'Ryan Perez', 'Mexico', '2025-04-20'),
(29, 'Hannah Fischer', 'Germany', '2025-05-15'),
(30, 'Jacob Moreno', 'Argentina', '2025-06-10');

-- Insert into courses table (20 records)
INSERT INTO courses (course_id, title, subject, level) VALUES
(1, 'Introduction to Programming', 'Computer Science', 'Beginner'),
(2, 'Data Structures', 'Computer Science', 'Intermediate'),
(3, 'Machine Learning Basics', 'Data Science', 'Beginner'),
(4, 'Advanced Calculus', 'Mathematics', 'Advanced'),
(5, 'Web Development', 'Computer Science', 'Intermediate'),
(6, 'Database Systems', 'Computer Science', 'Intermediate'),
(7, 'Statistics for Data Analysis', 'Statistics', 'Beginner'),
(8, 'Artificial Intelligence', 'Data Science', 'Advanced'),
(9, 'Linear Algebra', 'Mathematics', 'Intermediate'),
(10, 'Cloud Computing', 'Computer Science', 'Advanced'),
(11, 'Python Programming', 'Computer Science', 'Beginner'),
(12, 'Cybersecurity Fundamentals', 'Computer Science', 'Beginner'),
(13, 'Discrete Mathematics', 'Mathematics', 'Intermediate'),
(14, 'Deep Learning', 'Data Science', 'Advanced'),
(15, 'Software Engineering', 'Computer Science', 'Intermediate'),
(16, 'Probability Theory', 'Statistics', 'Intermediate'),
(17, 'Mobile App Development', 'Computer Science', 'Advanced'),
(18, 'Data Visualization', 'Data Science', 'Beginner'),
(19, 'Operating Systems', 'Computer Science', 'Advanced'),
(20, 'Game Development', 'Computer Science', 'Intermediate');

-- Insert into enrollments table (30 records)
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2023-02-01'),
(1, 3, '2023-03-01'),
(2, 5, '2023-03-15'),
(3, 11, '2023-04-01'),
(4, 7, '2023-05-01'),
(5, 2, '2023-06-01'),
(6, 6, '2023-07-01'),
(7, 9, '2023-08-01'),
(8, 12, '2023-09-01'),
(9, 1, '2023-10-01'),
(10, 3, '2023-11-01'),
(11, 5, '2023-12-01'),
(12, 11, '2024-01-01'),
(13, 8, '2024-02-01'),
(14, 14, '2024-03-01'),
(15, 15, '2024-04-01'),
(16, 18, '2024-05-01'),
(17, 12, '2024-06-01'),
(18, 17, '2024-07-01'),
(19, 9, '2024-08-01'),
(20, 10, '2024-09-01'),
(21, 1, '2024-10-01'),
(22, 3, '2024-11-01'),
(23, 5, '2024-12-01'),
(24, 11, '2025-01-01'),
(25, 7, '2025-02-01'),
(26, 2, '2025-03-01'),
(27, 6, '2025-04-01'),
(28, 9, '2025-05-01'),
(29, 12, '2025-06-01');

-- Insert into progress table (30 records)
INSERT INTO progress (student_id, course_id, completed_percent, last_accessed) VALUES
(1, 1, 80, '2023-03-10'),
(1, 3, 50, '2023-04-05'),
(2, 5, 90, '2023-04-20'),
(3, 11, 70, '2023-05-15'),
(4, 7, 100, '2023-06-10'),
(5, 2, 60, '2023-07-05'),
(6, 6, 85, '2023-08-01'),
(7, 9, 45, '2023-09-01'),
(8, 12, 95, '2023-10-01'),
(9, 1, 75, '2023-11-01'),
(10, 3, 65, '2023-12-01'),
(11, 5, 80, '2024-01-01'),
(12, 11, 90, '2024-02-01'),
(13, 8, 30, '2024-03-01'),
(14, 14, 55, '2024-04-01'),
(15, 15, 70, '2024-05-01'),
(16, 18, 85, '2024-06-01'),
(17, 12, 100, '2024-07-01'),
(18, 17, 40, '2024-08-01'),
(19, 9, 60, '2024-09-01'),
(20, 10, 75, '2024-10-01'),
(21, 1, 80, '2024-11-01'),
(22, 3, 50, '2024-12-01'),
(23, 5, 90, '2025-01-01'),
(24, 11, 70, '2025-02-01'),
(25, 7, 100, '2025-03-01'),
(26, 2, 60, '2025-04-01'),
(27, 6, 85, '2025-05-01'),
(28, 9, 45, '2025-06-01'),
(29, 12, 95, '2025-07-01');

#Q1- Find the most popular course per subject (by enrollments).

WITH EnrollmentCounts AS (
    SELECT 
        c.course_id,
        c.title,
        c.subject,
        COUNT(e.student_id) AS enrollment_count,
        ROW_NUMBER() OVER (PARTITION BY c.subject ORDER BY COUNT(e.student_id) DESC, c.course_id) AS rn
    FROM courses c
    LEFT JOIN enrollments e ON c.course_id = e.course_id
    GROUP BY c.course_id, c.title, c.subject
)
SELECT subject, title, enrollment_count
FROM EnrollmentCounts
WHERE rn = 1
ORDER BY subject;

#Q2- List students who completed more than 80% in at least 3 courses.

SELECT 
    s.student_id,
    s.name
FROM students s
JOIN progress p ON s.student_id = p.student_id
WHERE p.completed_percent > 80
GROUP BY s.student_id, s.name
HAVING COUNT(*) >= 3
ORDER BY s.student_id;
/*NOTE= IN THE GIVEN RECORDS, NO STUDENTS HAVEN'T COMPLETED 80% OF ALL OF THREE COURSES*/

#Q3- Calculate average course completion by level (e.g., beginner, intermediate).

SELECT 
    c.level,
    ROUND(AVG(p.completed_percent), 2) AS avg_completion_percent
FROM courses c
LEFT JOIN progress p ON c.course_id = p.course_id
GROUP BY c.level
ORDER BY c.level;

#Q4- Identify students inactive for more than 60 days.

SELECT 
    s.student_id,
    s.name,
    s.country,
    MAX(p.last_accessed) AS last_activity_date,
    (DATE('2025-09-23') - DATE(MAX(p.last_accessed))) AS days_inactive
FROM students s
LEFT JOIN progress p ON s.student_id = p.student_id
GROUP BY s.student_id, s.name, s.country
HAVING days_inactive > 60
ORDER BY days_inactive DESC;

#Q5- Determine the subject with the highest average completion rate.

SELECT 
    c.subject,
    ROUND(AVG(p.completed_percent), 2) AS avg_completion_percent
FROM courses c
JOIN progress p ON c.course_id = p.course_id
GROUP BY c.subject
ORDER BY avg_completion_percent DESC
LIMIT 1;