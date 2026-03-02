--DEPARTMENT TABLE
CREATE TABLE departments(
 	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INSTRUCTORS TABLE
CREATE TABLE instructors(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE,
	department_id INT REFERENCES departments(id) ON DELETE CASCADE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--STUDENT TABLE
CREATE TABLE students(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE student RENAME TO students;

-- COURSES TABLE
CREATE TABLE courses (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	syllabus VARCHAR(255) NOT NULL,
	department_id INT REFERENCES departments(id) ON DELETE CASCADE,
	instructor_id INT REFERENCES instructors(id) ON DELETE CASCADE,
	
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP	
);

-- ASSIGNMENTS TABLE
CREATE TABLE assignments(
	id SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL,
	course_id INT REFERENCES courses(id) ON DELETE CASCADE,
	
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP	
);

-- ENROLLMENTS TABLE
CREATE TABLE enrollments (
    student_id INT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    PRIMARY KEY (student_id, course_id),
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP	
);

-- Departments Seeded Data
INSERT INTO departments(name, created_at,updated_at)
VALUES
('Department 2',NOW(),NOW()),
('Department 3',NOW(),NOW()),
('Department 4',NOW(),NOW()),
('Department 5',NOW(),NOW()),
('Department 6',NOW(),NOW()),
('Department 7',NOW(),NOW()),
('Department 8',NOW(),NOW()),
('Department 9',NOW(),NOW()),
('Department 10',NOW(),NOW());

-- Instructors Seeded Data
INSERT INTO instructors(name,email,department_id, created_at,updated_at)
VALUES
('Instructors 1','instructors1@gmail.com',1,NOW(),NOW()),
('Instructors 2','instructors2@gmail.com',2,NOW(),NOW()),
('Instructors 3','instructors3@gmail.com',3,NOW(),NOW()),
('Instructors 4','instructors4@gmail.com',4,NOW(),NOW()),
('Instructors 5','instructors5@gmail.com',5,NOW(),NOW()),
('Instructors 6','instructors6@gmail.com',6,NOW(),NOW()),
('Instructors 7','instructors7@gmail.com',7,NOW(),NOW()),
('Instructors 8','instructors8@gmail.com',8,NOW(),NOW()),
('Instructors 9','instructors9@gmail.com',9,NOW(),NOW()),
('Instructors 10','instructors10@gmail.com',10,NOW(),NOW());

-- Students Seeded Data
INSERT INTO students(name,email, created_at,updated_at)
VALUES
('Student 1','student1@gmail.com',NOW(),NOW()),
('Student 2','student2@gmail.com',NOW(),NOW()),
('Student 3','student3@gmail.com',NOW(),NOW()),
('Student 4','student4@gmail.com',NOW(),NOW()),
('Student 5','student5@gmail.com',NOW(),NOW()),
('Student 6','student6@gmail.com',NOW(),NOW()),
('Student 7','student7@gmail.com',NOW(),NOW()),
('Student 8','student8@gmail.com',NOW(),NOW()),
('Student 9','student9@gmail.com',NOW(),NOW()),
('Student 10','student10@gmail.com',NOW(),NOW());

-- Courses Seeded Data
INSERT INTO courses(name,instructor_id,department_id,syllabus, created_at,updated_at)
VALUES
('Course 1',1,1,'Syllabus for course 1',NOW(),NOW()),
('Course 2',2,2,'Syllabus for course 2',NOW(),NOW()),
('Course 3',3,3,'Syllabus for course 3',NOW(),NOW()),
('Course 4',4,4,'Syllabus for course 4',NOW(),NOW()),
('Course 5',5,5,'Syllabus for course 5',NOW(),NOW()),
('Course 6',6,6,'Syllabus for course 6',NOW(),NOW()),
('Course 7',7,7,'Syllabus for course 7',NOW(),NOW()),
('Course 8',8,8,'Syllabus for course 8',NOW(),NOW()),
('Course 9',9,9,'Syllabus for course 9',NOW(),NOW()),
('Course 10',10,10,'Syllabus for course 10',NOW(),NOW());

-- Assignments Seeded Data
INSERT INTO assignments(title,course_id, created_at,updated_at)
VALUES
('Assignmets 1',1,NOW(),NOW()),
('Assignmets 2',2,NOW(),NOW()),
('Assignmets 3',3,NOW(),NOW()),
('Assignmets 4',4,NOW(),NOW()),
('Assignmets 5',5,NOW(),NOW()),
('Assignmets 6',6,NOW(),NOW()),
('Assignmets 7',7,NOW(),NOW()),
('Assignmets 8',8,NOW(),NOW()),
('Assignmets 9',9,NOW(),NOW()),
('Assignmets 10',10,NOW(),NOW());

-- Enrollments Seeded Data 
INSERT INTO enrollments(student_id,course_id, created_at,updated_at)
VALUES
(1,1,NOW(),NOW()),
(2,2,NOW(),NOW()),
(3,3,NOW(),NOW()),
(4,4,NOW(),NOW()),
(5,5,NOW(),NOW()),
(6,6,NOW(),NOW()),
(7,7,NOW(),NOW()),
(8,8,NOW(),NOW()),
(9,9,NOW(),NOW()),
(10,10,NOW(),NOW());

-- Get list of all courses
Select id, name, syllabus From courses;

-- Get all the departments
SELECT id,name FROM departments;

-- Get all details regarding courses
SELECT c.id AS course_id, c.name AS course_name,
	c.syllabus AS course_syllabus,i.name AS instructor_name,
	d.name AS department_name
FROM courses c 
INNER JOIN instructors i ON c.instructor_id = i.id
INNER JOIN departments d ON c.department_id = d.id;

-- Get all Departments with instructure name and email
SELECT d.name AS department_name,
	i.name AS instructure_name,
	i.email AS instructure_email
FROM departments d
LEFT JOIN instructors i
ON i.department_id = d.id;

-- Get all Instructor name and email with department name
SELECT d.name AS department_name,
	i.name AS instructure_name,
	i.email AS instructure_email
FROM departments d
RIGHT JOIN instructors i
ON i.department_id = d.id;

-- SQL Practice
-- 1. List all departments (for an admin dashboard or dropdown).
SELECT name AS department_name FROM departments;

-- 2. Get one department (by ID) with all its details.
SELECT id AS department_id,name AS department_name FROM departments;

-- 3. List all instructors in a department.
SELECT name AS instructor_name,
	email AS instructor_email
FROM instructors WHERE department_id =3;

-- 4. List all courses offered in a department.
SELECT name AS course_name
FROM courses WHERE department_id =3; 

-- 5. List all instructors (could be used in an admin panel).
SELECT name AS instructor_name,
	email AS instructor_email
FROM instructors;

-- 6. Get a specific instructor by ID.
SELECT name AS instructor_name,
	email AS instructor_email
FROM instructors WHERE id =3;

-- 7. Get all courses taught by a specific instructor.
SELECT c.name AS course_name,
	i.name AS instructor_name
FROM courses c
LEFT JOIN instructors i ON c.instructor_id = i.id WHERE i.id =3;

-- 8. Find which department an instructor belongs to.
SELECT d.name AS department_name,
	i.name AS instructor_name
FROM departments d
LEFT JOIN instructors i ON i.department_id = d.id
WHERE i.id =3;

-- 9. List all students.
SELECT name AS student_name, email AS student_email
FROM students;

-- 10. Get a student by ID.
SELECT name AS student_name, email AS student_email
FROM students WHERE id= 2;

-- 11. Find all courses a student is enrolled in.
SELECT c.name AS course_name,
	s.name AS student_name
FROM courses c 
LEFT JOIN enrollments e ON e.course_id =c.id
LEFT JOIN students s ON s.id =e.student_id
WHERE e.student_id =2;

-- 12. List all students not enrolled in any courses.
-- SELECT c.name AS course_name,
-- 	s.name AS student_name
-- FROM courses c 
-- LEFT JOIN enrollments e ON e.course_id =c.id
-- LEFT JOIN students s ON s.id =e.student_id;

-- 13. List all courses (show instructor name too).
SELECT c.name AS course_name,
	i.name AS instructor_name
FROM courses c 
LEFT JOIN instructors i ON c.instructor_id = i.id;

-- 14. Get a specific course (by ID) with department & instructor info.
SELECT c.name AS course_name,
	d.name AS department_name,
	i.name AS instructor_name
FROM courses c
LEFT JOIN departments d ON d.id =c.department_id
LEFT JOIN instructors i ON i.id =c.instructor_id;

-- 15. List all students in a particular course.̀̀