-- Inventory Tracking, E-commerce Store, etc.).

-- Create a relational database schema that includes:

-- Well-structured tables.

-- Proper constraints (PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE).

-- Relationships (One-to-One, One-to-Many, Many-to-Many, where applicable).

-- Use SQL to implement your design. 

-- Deliverables:

-- A single .sql file containing:

-- CREATE DATABASE statement

-- CREATE TABLE statements

-- Relationship constraints

-- Create the database
CREATE DATABASE IF NOT EXISTS student_record;

CREATE   TABLE student_record (
 student_Id INT  PRIMARY KEY auto_increment,
 studentName VARCHAR (100) NOT NULL,
 phoneNumber INT,
 address VARCHAR (100) NOT NULL,
 course VARCHAR (50) NOT NULL,
 department VARCHAR(100) NOT NULL,
 email VARCHAR (100) NOT NULL
);

INSERT INTO student_record(studentName, phoneNumber, address, course, department, email)
VALUES ("nuraini",08064973825, "After mypa Junction", "Rubby", "computer sci", "apantifad@gmail.com"),
("Abubakar",08033875162, "rafinyashi","python", "info tech", "abubakargmail.com"),
("fahad", 08045456778, "minna","javascript", "library", "yahaya@gmail.com"),
("Rabi",  08052344556,  "tunga",  "kotlin", " software eng", "rabi@gmail.com");

SELECT * FROM student_record;

CREATE TABLE Student (
    Student_id INT PRIMARY KEY   auto_increment,
    studentName VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    address VARCHAR (100)  NOT NULL
);

ALTER TABLE Student_Courses
ADD CONSTRAINT student_id  
FOREIGN KEY (Student_id) 
REFERENCES Student(Student_id);

-- Courses table (atomic values)
CREATE TABLE Student_Courses (
    Course_id INT AUTO_INCREMENT PRIMARY KEY,
    Student_id INT,
    Course_Name VARCHAR(100),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id)
);
-- Insert data
INSERT INTO Student(studentName, email, address) VALUES
( 'nuraini','apantifad@gmail.com','after mypa junction'),
( 'abubakar', 'abubakar@gmail.com', 'rafinyashi'),
( 'fahad', 'fahad@gmail.com', 'minna'),
( 'rabi','rabi@gmail.com', 'tunga');

INSERT INTO Student_Courses( Course_Name) VALUES
('Introduction to Python'),
( 'Intermediate Python'),
( 'Cleaning Data in R'),
('Machine Learning Toolbox'),
( 'Deep Learning in Python');


SELECT * FROM student_record;

-- ### Second Normal Form (2NF)

-- Eliminates partial dependencies by ensuring that **non-key attributes** depend only on the **primary key**.

-- What this means, in essence, is that there should be a direct relationship between each column and the primary key, and not between other columns.
-- ##### Unnormalized (violates 2NF)

CREATE TABLE department(
department_id INT AUTO_INCREMENT PRIMARY KEY,
departmentName VARCHAR(100) NOT NULL,
student_Id INT,
course_id INT ,
FOREIGN KEY(student_Id, course_id) REFERENCES student_record(student_Id, course_id),
FOREIGN KEY (course_id) REFERENCES course(course_id)

);

INSERT INTO department(department_id, departmentName,student_id,course_id)
VALUES(234,345, 432, 'computer sci',1 ),
(908,876, 190, 'info tech',2 ),
(234,345, 432, 'library',2 ),
(098,876, 435, 'software',3 );

-- ##### 📌 Normalized to 2NF
-- We separate **Department details** into their own table, since they depend only on **Department_id**, not the full (Student_id, Course_id) key.

CREATE TABLE student(
student_Id INT AUTO_INCREMENT
);

CREATE TABLE student_courses(
course_id INT AUTO_INCREMENT
);
CREATE TABLE department(
department_id INT AUTO_INCREMENT,
departmentName VARCHAR(100) NOT NULL
); 

-- Course-Instructor relationship (each course has an instructor)
CREATE TABLE Course_department (
    Course_id INT PRIMARY KEY,
    department_id INT,
    FOREIGN KEY (Course_id) REFERENCES Course(Course_id),
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Insert data
-- Insert Students
INSERT INTO Student (Student_id) VALUES
(235),
(455),
(767);
INSERT INTO Course (Course_id) VALUES
(2001),
(2345),
(6584);


INSERT INTO department (department_id, department_Name) VALUES
( 'computer xci'),
( 'info tech'),
( 'library'),
('software engineer');

### Third Normal Form (3NF)
##### Unnormalized (violates 3NF)
-- ```sql
CREATE TABLE Course_Info (
    Course_id INT PRIMARY KEY,
    department_id INT,
    departmentName VARCHAR(100),
    Tech VARCHAR(50)
);

INSERT INTO Course_Info (Course_id, department_id,department_Name, Tech) VALUES
(2001, 560, 'computer sci', 'cybersequrity'),
(2345, 658, 'info tech', 'sql'),
(6584, 999, 'library', 'R');


##### 📌 Normalize to 3NF

-- Instructors table (no redundancy)
CREATE TABLE department (
    department_id INT PRIMARY KEY,
    departmentName VARCHAR(100)
);

-- Courses table (each course belongs to one tech)
CREATE TABLE Course (
    Course_id INT PRIMARY KEY,
    Tech VARCHAR(50)
);

-- Relationship: which instructor teaches which course
CREATE TABLE Course_department (
    Course_id INT PRIMARY KEY,
    department_id INT,
    FOREIGN KEY (Course_id) REFERENCES Course(Course_id),
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Insert department
INSERT INTO department (department_id, departmentName) VALUES
(560, 'computer scie'),
(658, 'info tech'),
(999, 'library'),
(2222, 'software engineer');

-- Insert Courses
INSERT INTO Course (Course_id, Tech) VALUES
(2001, 'Python'),
(2345, 'SQL'),
(6584, 'R');

-- Assign Instructors to Courses
INSERT INTO Course_department (Course_id, department_id) VALUES
(2001, 560),
(2345, 658),
(6584, 999);
