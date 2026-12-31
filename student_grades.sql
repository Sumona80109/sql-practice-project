
-- ============================================
-- Project: A Student Grades Schema
-- Database: PostgreSQL
-- ============================================


-- 1. CREATE STUDENTS TABLE

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    birth_date DATE,
    enrollment_date DATE DEFAULT CURRENT_DATE
);


SELECT * FROM students;


-- 2. CREATE COURSES TABLE

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_name VARCHAR(100) NOT NULL,
    credits INTEGER NOT NULL CHECK (credits > 0)
);


SELECT * FROM courses;


-- 3. CREATE GRADES TABLE

CREATE TABLE grades (
    grade_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_id INTEGER NOT NULL REFERENCES courses(course_id),
    grade NUMERIC(5,2) NOT NULL CHECK (grade BETWEEN 0 AND 100),
    UNIQUE (student_id, course_id)
);


SELECT * FROM grades;


-- 4. INSERT COURSES

INSERT INTO courses (course_name, instructor_name, credits)
VALUES
    ('Databases', 'Mr. Rahman', 3),
    ('Statistics', 'Ms. Sarah', 4),
    ('Algorithms', 'Mr. Ahmed', 3);


SELECT * FROM courses;


-- 5. INSERT STUDENTS

INSERT INTO students (full_name, email, birth_date)
VALUES
    ('Ayesha Rahman', 'ayesha@gmail.com', '2000-05-12'),
    ('Karim Ahmed', 'karim@gmail.com', NULL),
    ('Nadia Islam', 'nadia@gmail.com', '2001-02-15');


SELECT * FROM students;


-- 6. INSERT GRADES

INSERT INTO grades (student_id, course_id, grade)
VALUES
    (1, 1, 85.50),
    (1, 2, 90.00),
    (2, 1, 78.50),
    (3, 3, 92.00);


SELECT * FROM grades;


-- 7. UPDATE FIRST STUDENT

UPDATE students
SET email = 'ayesha.rahman@gmail.com'
WHERE student_id = 1;


SELECT * FROM students
WHERE student_id = 1;


-- 8. UPDATE SECOND STUDENT

UPDATE students
SET birth_date = '1999-08-20'
WHERE student_id = 2;


SELECT * FROM students
WHERE student_id = 2;


-- 9. DELETE NADIA'S GRADE FIRST

DELETE FROM grades
WHERE student_id = 3;


SELECT * FROM grades
WHERE student_id = 3;


-- 10. DELETE NADIA

DELETE FROM students
WHERE student_id = 3;


SELECT * FROM students
WHERE student_id = 3;


-- 11. FINAL VERIFICATION


SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM grades;


-- 12. JOIN THREE TABLES

SELECT
    s.full_name,
    c.course_name,
    g.grade
FROM grades g
JOIN students s
    ON s.student_id = g.student_id
JOIN courses c
    ON c.course_id = g.course_id;
