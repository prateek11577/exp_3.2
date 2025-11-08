-- ============================================================
-- DATABASE SETUP FOR WEB APPLICATION
-- Web Applications Using Servlets and JSP
-- ============================================================

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

-- ============================================================
-- PART A: User Login Table
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample users for login testing
INSERT INTO users (username, password, email, full_name) VALUES
('admin', 'admin123', 'admin@example.com', 'Administrator'),
('john', 'john123', 'john@example.com', 'John Doe'),
('jane', 'jane123', 'jane@example.com', 'Jane Smith'),
('student1', 'pass123', 'student1@example.com', 'Alice Johnson'),
('student2', 'pass123', 'student2@example.com', 'Bob Williams');

-- ============================================================
-- PART B: Employee Table for JDBC Integration
-- ============================================================
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    position VARCHAR(50),
    salary DECIMAL(10, 2),
    email VARCHAR(100),
    phone VARCHAR(20),
    hire_date DATE,
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample employee records
INSERT INTO employees (emp_id, name, department, position, salary, email, phone, hire_date, status) VALUES
('EMP001', 'John Anderson', 'IT', 'Software Engineer', 75000.00, 'john.anderson@company.com', '555-0101', '2020-01-15', 'Active'),
('EMP002', 'Sarah Johnson', 'HR', 'HR Manager', 65000.00, 'sarah.johnson@company.com', '555-0102', '2019-03-20', 'Active'),
('EMP003', 'Michael Brown', 'IT', 'Senior Developer', 85000.00, 'michael.brown@company.com', '555-0103', '2018-06-10', 'Active'),
('EMP004', 'Emily Davis', 'Finance', 'Accountant', 60000.00, 'emily.davis@company.com', '555-0104', '2021-02-01', 'Active'),
('EMP005', 'David Wilson', 'Marketing', 'Marketing Specialist', 55000.00, 'david.wilson@company.com', '555-0105', '2020-09-15', 'Active'),
('EMP006', 'Lisa Martinez', 'IT', 'Database Administrator', 78000.00, 'lisa.martinez@company.com', '555-0106', '2019-11-05', 'Active'),
('EMP007', 'James Taylor', 'Operations', 'Operations Manager', 70000.00, 'james.taylor@company.com', '555-0107', '2017-04-20', 'Active'),
('EMP008', 'Jennifer Lee', 'IT', 'QA Engineer', 68000.00, 'jennifer.lee@company.com', '555-0108', '2020-07-12', 'Active'),
('EMP009', 'Robert Garcia', 'Sales', 'Sales Executive', 62000.00, 'robert.garcia@company.com', '555-0109', '2021-05-08', 'Active'),
('EMP010', 'Maria Rodriguez', 'HR', 'Recruiter', 58000.00, 'maria.rodriguez@company.com', '555-0110', '2022-01-10', 'Active');

-- ============================================================
-- PART C: Attendance Table for Student Portal
-- ============================================================
CREATE TABLE IF NOT EXISTS attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,
    date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_student (student_id),
    INDEX idx_date (date),
    INDEX idx_status (status)
);

-- Insert sample attendance records
INSERT INTO attendance (student_id, student_name, status, date) VALUES
('STU001', 'Alice Johnson', 'Present', '2025-01-15'),
('STU002', 'Bob Williams', 'Present', '2025-01-15'),
('STU003', 'Charlie Brown', 'Absent', '2025-01-15'),
('STU004', 'Diana Prince', 'Present', '2025-01-15'),
('STU005', 'Edward Norton', 'Present', '2025-01-15'),
('STU001', 'Alice Johnson', 'Present', '2025-01-16'),
('STU002', 'Bob Williams', 'Absent', '2025-01-16'),
('STU003', 'Charlie Brown', 'Present', '2025-01-16'),
('STU004', 'Diana Prince', 'Present', '2025-01-16'),
('STU005', 'Edward Norton', 'Present', '2025-01-16'),
('STU001', 'Alice Johnson', 'Present', '2025-01-17'),
('STU002', 'Bob Williams', 'Present', '2025-01-17'),
('STU003', 'Charlie Brown', 'Present', '2025-01-17'),
('STU004', 'Diana Prince', 'Absent', '2025-01-17'),
('STU005', 'Edward Norton', 'Present', '2025-01-17');

-- ============================================================
-- Additional Tables (Optional)
-- ============================================================

-- Students Master Table
CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL UNIQUE,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    course VARCHAR(50),
    year INT,
    section VARCHAR(10),
    enrollment_date DATE,
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample students
INSERT INTO students (student_id, student_name, email, phone, course, year, section, enrollment_date, status) VALUES
('STU001', 'Alice Johnson', 'alice.johnson@student.edu', '555-1001', 'Computer Science', 2, 'A', '2023-08-01', 'Active'),
('STU002', 'Bob Williams', 'bob.williams@student.edu', '555-1002', 'Computer Science', 2, 'A', '2023-08-01', 'Active'),
('STU003', 'Charlie Brown', 'charlie.brown@student.edu', '555-1003', 'Information Technology', 2, 'B', '2023-08-01', 'Active'),
('STU004', 'Diana Prince', 'diana.prince@student.edu', '555-1004', 'Computer Science', 2, 'A', '2023-08-01', 'Active'),
('STU005', 'Edward Norton', 'edward.norton@student.edu', '555-1005', 'Computer Science', 2, 'B', '2023-08-01', 'Active');

-- ============================================================
-- VIEWS FOR REPORTING
-- ============================================================

-- View: Employee Summary
CREATE OR REPLACE VIEW employee_summary AS
SELECT 
    department,
    COUNT(*) as total_employees,
    AVG(salary) as avg_salary,
    MIN(salary) as min_salary,
    MAX(salary) as max_salary
FROM employees
WHERE status = 'Active'
GROUP BY department;

-- View: Attendance Summary
CREATE OR REPLACE VIEW attendance_summary AS
SELECT 
    student_id,
    student_name,
    COUNT(*) as total_days,
    SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) as present_days,
    SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) as absent_days,
    ROUND((SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2) as attendance_percentage
FROM attendance
GROUP BY student_id, student_name
ORDER BY attendance_percentage DESC;

-- ============================================================
-- STORED PROCEDURES (Optional)
-- ============================================================

DELIMITER //

-- Procedure to get employee by department
CREATE PROCEDURE GetEmployeesByDepartment(IN dept_name VARCHAR(50))
BEGIN
    SELECT * FROM employees 
    WHERE department = dept_name AND status = 'Active'
    ORDER BY name;
END //

-- Procedure to get attendance statistics for a student
CREATE PROCEDURE GetStudentAttendanceStats(IN stud_id VARCHAR(20))
BEGIN
    SELECT 
        student_id,
        student_name,
        COUNT(*) as total_records,
        SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) as present_count,
        SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) as absent_count,
        ROUND((SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2) as percentage
    FROM attendance
    WHERE student_id = stud_id
    GROUP BY student_id, student_name;
END //

DELIMITER ;

-- ============================================================
-- VERIFY DATA
-- ============================================================

-- Check table counts
SELECT 'users' as table_name, COUNT(*) as record_count FROM users
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'attendance', COUNT(*) FROM attendance
UNION ALL
SELECT 'students', COUNT(*) FROM students;

-- Show all tables
SHOW TABLES;

SELECT 'Database setup completed successfully!' as status;
