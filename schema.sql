-- Create the database if it does not exist
CREATE DATABASE IF NOT EXISTS srms_db;
USE srms_db;

-- Table to store student personal details
CREATE TABLE IF NOT EXISTS student (
    student_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    semester INT NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    CONSTRAINT chk_semester CHECK (semester BETWEEN 1 AND 8)
);

-- Table to store student marks and calculated grades
CREATE TABLE IF NOT EXISTS marks (
    mark_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    subject1 INT NOT NULL,
    subject2 INT NOT NULL,
    subject3 INT NOT NULL,
    subject4 INT NOT NULL,
    subject5 INT NOT NULL,
    total INT NOT NULL,
    percentage DECIMAL(5, 2) NOT NULL,
    grade VARCHAR(2) NOT NULL,
    CONSTRAINT chk_subject1 CHECK (subject1 BETWEEN 0 AND 100),
    CONSTRAINT chk_subject2 CHECK (subject2 BETWEEN 0 AND 100),
    CONSTRAINT chk_subject3 CHECK (subject3 BETWEEN 0 AND 100),
    CONSTRAINT chk_subject4 CHECK (subject4 BETWEEN 0 AND 100),
    CONSTRAINT chk_subject5 CHECK (subject5 BETWEEN 0 AND 100),
    CONSTRAINT fk_marks_student FOREIGN KEY (student_id) REFERENCES student(student_id) ON DELETE CASCADE
);
