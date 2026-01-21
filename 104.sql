CREATE DATABASE IF NOT EXISTS sih25011;
USE sih25011;
CREATE USER IF NOT EXISTS 'Learnity'@'localhost' IDENTIFIED BY 'qwerty@#0113';
GRANT ALL PRIVILEGES ON sih25011.* TO 'Learnity'@'localhost';
FLUSH PRIVILEGES;
DROP TABLE IF EXISTS Timetable_103;
DROP TABLE IF EXISTS Attendance_104;
DROP TABLE IF EXISTS Notifications_105;
DROP TABLE IF EXISTS Faculty_Timetable;
DROP TABLE IF EXISTS Students_101;
DROP TABLE IF EXISTS Faculty_101;

CREATE TABLE Students_101 (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    face_id VARCHAR(100) UNIQUE,
    interest_domain VARCHAR(100),
    face_path VARCHAR(255),
    attendance_marked BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Faculty_101 (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department VARCHAR(100),
    face_id VARCHAR(100) UNIQUE,
    face_path VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Timetable_103 (
    lecture_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    faculty_id INT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    day_of_week VARCHAR(20) NOT NULL,
    lecture_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students_101(student_id),
    FOREIGN KEY (faculty_id) REFERENCES Faculty_101(faculty_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Attendance_104 (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    faculty_id INT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    attendance_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Present','Absent','Late') NOT NULL DEFAULT 'Present',
    exit_time DATETIME,
    FOREIGN KEY (student_id) REFERENCES Students_101(student_id),
    FOREIGN KEY (faculty_id) REFERENCES Faculty_101(faculty_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Notifications_105 (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    recipient_id INT,
    recipient_type ENUM('student','faculty'),
    message TEXT,
    student_name VARCHAR(100),
    student_email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Faculty_Timetable (
    timetable_id INT AUTO_INCREMENT PRIMARY KEY,
    faculty_id INT,
    subject VARCHAR(100),
    start_time TIME,
    end_time TIME,
    day_of_week VARCHAR(20),
    lecture_date DATE NOT NULL,
    FOREIGN KEY (faculty_id) REFERENCES Faculty_101(faculty_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


INSERT INTO Students_101 (name, email, face_id, face_path, interest_domain) VALUES
('Aarav Sharma', 'aarav@example.com', 'face021', '/faces/aarav.jpg', 'AI/ML'),
('Riya Mehta', 'riya@example.com', 'face022', '/faces/riya.jpg', 'Web Development'),
('Kabir Singh', 'kabir@example.com', 'face023', '/faces/kabir.jpg', 'Data Science'),
('Ananya Verma', 'ananya@example.com', 'face024', '/faces/ananya.jpg', 'Cybersecurity'),
('Vivaan Joshi', 'vivaan@example.com', 'face025', '/faces/vivaan.jpg', 'Cloud Computing'),
('Ishita Gupta', 'ishita@example.com', 'face026', '/faces/ishita.jpg', 'IoT'),
('Yash Malhotra', 'yash@example.com', 'face027', '/faces/yash.jpg', 'AI/ML'),
('Tanya Kapoor', 'tanya@example.com', 'face028', '/faces/tanya.jpg', 'UI/UX'),
('Arnav Bansal', 'arnav@example.com', 'face029', '/faces/arnav.jpg', 'Blockchain'),
('Kiara Singh', 'kiara@example.com', 'face030', '/faces/kiara.jpg', 'Data Science'),
('Shudhashu', 'shudhashu@example.com', 'face031', '/faces/shudhashu.jpg', 'IoT'),
('Nikunj Goel', 'nikunj@example.com', 'face032', '/faces/nikunj.jpg', 'AI/ML'),
('Diya Jindal', 'diya@example.com', 'face033', '/faces/diya.jpg', 'Data Science'),
('Lakshay Goel', 'lakshay@example.com', 'face034', '/faces/lakshay.jpg', 'Cybersecurity'),
('Nishant Singh', 'nishant@example.com', 'face035', '/faces/nishant.jpg', 'Cloud Computing'),
('Manya Arora', 'manya@example.com', 'face036', '/faces/manya.jpg', 'Web Development'),
('Arjun Malhotra', 'arjun@example.com', 'face037', '/faces/arjun.jpg', 'AI/ML'),
('Simran Kaur', 'simran@example.com', 'face038', '/faces/simran.jpg', 'UI/UX'),
('Rahul Sharma', 'rahul@example.com', 'face039', '/faces/rahul.jpg', 'Blockchain'),
('Priya Verma', 'priya@example.com', 'face040', '/faces/priya.jpg', 'Data Science');

INSERT INTO Faculty_101 (name, email, department) VALUES
('Prof. Mehta', 'mehta@example.com', 'Computer Science'),
('Dr. Kapoor', 'kapoor@example.com', 'Databases'),
('Prof. Raghav', 'raghav@example.com', 'Cybersecurity'),
('Dr. Nisha', 'nisha@example.com', 'Cloud Computing')
ON DUPLICATE KEY UPDATE
name = VALUES(name),
department = VALUES(department);



-- Monday
INSERT INTO Timetable_103 (student_id, faculty_id, subject, start_time, end_time, day_of_week, lecture_date) VALUES
(1,1,'Mathematics','08:30:00','09:30:00','Monday','2025-09-22'),
(1,2,'Physics','09:30:00','10:30:00','Monday','2025-09-22'),
(1,3,'Chemistry','10:30:00','11:30:00','Monday','2025-09-22'),
(1,4,'Computer Science','11:30:00','12:30:00','Monday','2025-09-22'),
(1,4,'English','12:30:00','13:30:00','Monday','2025-09-22');

-- Tuesday
INSERT INTO Timetable_103 VALUES
(1,2,'Physics','08:30:00','09:30:00','Tuesday','2025-09-23'),
(1,3,'Chemistry','09:30:00','10:30:00','Tuesday','2025-09-23'),
(1,1,'Mathematics','10:30:00','11:30:00','Tuesday','2025-09-23'),
(1,5,'English','11:30:00','12:30:00','Tuesday','2025-09-23'),
(1,4,'Computer Science','12:30:00','13:30:00','Tuesday','2025-09-23');

-- Wednesday
INSERT INTO Timetable_103 VALUES
(1,1,'Mathematics','08:30:00','09:30:00','Wednesday','2025-09-24'),
(1,4,'Computer Science','09:30:00','10:30:00','Wednesday','2025-09-24'),
(1,2,'Physics','10:30:00','11:30:00','Wednesday','2025-09-24'),
(1,3,'Chemistry','11:30:00','12:30:00','Wednesday','2025-09-24'),
(1,4,'English','12:30:00','13:30:00','Wednesday','2025-09-24');

-- Thursday
INSERT INTO Timetable_103 VALUES
(1,4,'English','08:30:00','09:30:00','Thursday','2025-09-25'),
(1,2,'Physics','09:30:00','10:30:00','Thursday','2025-09-25'),
(1,1,'Mathematics','10:30:00','11:30:00','Thursday','2025-09-25'),
(1,4,'Computer Science','11:30:00','12:30:00','Thursday','2025-09-25'),
(1,3,'Chemistry','12:30:00','13:30:00','Thursday','2025-09-25');

-- Friday
INSERT INTO Timetable_103 
(student_id, faculty_id, subject, start_time, end_time, day_of_week, lecture_date) VALUES
(1,3,'Chemistry','08:30:00','09:30:00','Friday','2025-09-26'), 
(1,1,'Mathematics','09:30:00','10:30:00','Friday','2025-09-26'), 
(1,5,'English','10:30:00','11:30:00','Friday','2025-09-26'), 
(1,2,'Physics','11:30:00','12:30:00','Friday','2025-09-26'), 
(1,4,'Computer Science','12:30:00','13:30:00','Friday','2025-09-26');


