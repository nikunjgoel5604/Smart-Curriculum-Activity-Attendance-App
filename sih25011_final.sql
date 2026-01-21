-- ===============================================
-- Database Creation
-- ===============================================
CREATE DATABASE IF NOT EXISTS sih25011;
USE sih25011;

-- ===============================================
-- User Creation and Privileges
-- ===============================================
CREATE USER IF NOT EXISTS 'Learnity'@'localhost' IDENTIFIED BY 'qwerty@#0113';
GRANT ALL PRIVILEGES ON sih25011.* TO 'Learnity'@'localhost';
FLUSH PRIVILEGES;

-- ===============================================
-- Table: Students_101
-- ===============================================
DROP TABLE IF EXISTS Students_101;
CREATE TABLE IF NOT EXISTS Students_101 (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    face_id VARCHAR(100) UNIQUE,
    interest_domain VARCHAR(100),
    face_path VARCHAR(255),
    attendance_marked BOOLEAN DEFAULT FALSE
);

-- ===============================================
-- Table: Faculty_101 (Example)
-- ===============================================
DROP TABLE IF EXISTS Faculty_101;
CREATE TABLE IF NOT EXISTS Faculty_101 (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department VARCHAR(100),
    face_id VARCHAR(100) UNIQUE,
    face_path VARCHAR(255)
);

-- ===============================================
-- Table: Timetable (Example)
-- ===============================================
DROP TABLE IF EXISTS Timetable;
CREATE TABLE IF NOT EXISTS Timetable (
    timetable_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    faculty_id INT,
    day_of_week VARCHAR(20),
    start_time TIME,
    end_time TIME,
    subject VARCHAR(100),
    FOREIGN KEY (student_id) REFERENCES Students_101(student_id),
    FOREIGN KEY (faculty_id) REFERENCES Faculty_101(faculty_id)
);

-- ===============================================
-- Table: Attendance (Example)
-- ===============================================
DROP TABLE IF EXISTS Attendance;
CREATE TABLE IF NOT EXISTS Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    timetable_id INT,
    attendance_date DATE,
    status BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (student_id) REFERENCES Students_101(student_id),
    FOREIGN KEY (timetable_id) REFERENCES Timetable(timetable_id)
);

-- ===============================================
-- Table: Notifications (Example)
-- ===============================================
DROP TABLE IF EXISTS Notifications;
CREATE TABLE IF NOT EXISTS Notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    message VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    read_status BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (student_id) REFERENCES Students_101(student_id)
);

-- ===============================================
-- End of SQL File
-- ===============================================
