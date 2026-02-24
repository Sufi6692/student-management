CREATE DATABASE IF NOT EXISTS StudentManagement_db;

USE StudentManagement_db;


CREATE TABLE Students_Table (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(150) NOT NULL UNIQUE,
gender ENUM('Male','Female','Other'),
dob DATE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE Courses_Table (
course_id INT AUTO_INCREMENT PRIMARY KEY,
course_name VARCHAR(100) NOT NULL,
duration INT,
fee INT
);


CREATE TABLE Enrollments_Table (
enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT,
course_id INT,
enrollment_date DATE,
FOREIGN KEY (student_id) REFERENCES Students_Table(id),
FOREIGN KEY (course_id) REFERENCES Courses_Table(course_id)
);