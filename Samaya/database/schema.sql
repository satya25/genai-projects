-- =====================================================
-- SAMAYA - Intelligent Timetable & Resource Management
-- CSE Department Database Schema (Phase I: MVP)
-- =====================================================
-- NO FOREIGN KEYS - Application logic handles integrity
-- MySQL 8.0+ (XAMPP Compatible)
-- =====================================================

/*!40101 SET NAMES utf8mb4 */;

-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE IF NOT EXISTS samaya_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE samaya_db;

-- =====================================================
-- 1. USERS TABLE - All roles (Student/Faculty/HOD/Staff)
-- Purpose: Authentication + Role-based access control
-- =====================================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(20) UNIQUE NOT NULL,  -- USN: 1BM21CS001, EmpID: CSE001
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role ENUM('student', 'faculty', 'hod', 'lab_staff', 'admin') NOT NULL,
    department VARCHAR(10) DEFAULT 'CSE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='All users with RBAC roles';

-- Sample data
INSERT INTO users (user_id, name, email, role) VALUES
('1BM21CS001', 'Alice Student', 'alice@stu.cse', 'student'),
('CSE001', 'Dr. Rao', 'rao@cse', 'faculty'),
('CSEHOD', 'Prof. Sharma', 'hod@cse', 'hod'),
('LAB01', 'Lab Tech', 'lab1@cse', 'lab_staff');

-- =====================================================
-- 2. COURSES TABLE - Subjects taught (DS, OS, CN, etc.)
-- Purpose: Timetable generation input
-- =====================================================
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(10) UNIQUE NOT NULL,  -- CS301, CS401
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    semester INT NOT NULL,  -- Sem-3, Sem-5, Sem-7
    theory_hours INT DEFAULT 3,
    lab_hours INT DEFAULT 0,
    elective BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Courses for timetable generation';

-- Sample data
INSERT INTO courses (course_code, course_name, credits, semester, theory_hours, lab_hours) VALUES
('CS301', 'Data Structures', 4, 3, 3, 2),
('CS303', 'Operating Systems', 4, 3, 3, 2),
('CS305', 'Computer Networks', 4, 3, 3, 2);

-- =====================================================
-- 3. FACULTY TABLE - Teachers + Availability
-- Purpose: Scheduling constraints (no double-booking)
-- =====================================================
CREATE TABLE faculty (
    id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id VARCHAR(10) UNIQUE NOT NULL,  -- CSE001, CSE002
    name VARCHAR(100) NOT NULL,
    designation VARCHAR(50),
    specialization VARCHAR(100),
    max_hours_per_day INT DEFAULT 6,
    preferred_days VARCHAR(50),  -- 'Mon,Wed,Fri'
    unavailable_slots JSON,  -- [{"day":"Mon","slot":"10-12"}]
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Faculty availability constraints';

-- Sample data
INSERT INTO faculty (emp_id, name, designation, specialization, max_hours_per_day) VALUES
('CSE001', 'Dr. Rao', 'Professor', 'Data Structures', 6),
('CSE002', 'Prof. Patel', 'Associate Prof', 'OS', 5);

-- =====================================================
-- 4. ROOMS TABLE - Classrooms + Labs
-- Purpose: Room allocation + occupancy tracking
-- =====================================================
CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    room_code VARCHAR(10) UNIQUE NOT NULL,  -- CSE101, LAB1, LAB2
    room_type ENUM('classroom', 'lab', 'hall') NOT NULL,
    capacity INT NOT NULL,
    projector BOOLEAN DEFAULT TRUE,
    ac BOOLEAN DEFAULT FALSE,
    default_slot_duration INT DEFAULT 120,  -- minutes (2hrs for labs)
    status ENUM('available', 'maintenance') DEFAULT 'available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Physical room inventory';

-- Sample data
INSERT INTO rooms (room_code, room_type, capacity, projector, ac) VALUES
('CSE101', 'classroom', 60, TRUE, TRUE),
('LAB1', 'lab', 30, TRUE, FALSE),
('LAB2', 'lab', 30, TRUE, FALSE),
('AUD1', 'hall', 150, TRUE, TRUE);

-- =====================================================
-- 5. TIMETABLES TABLE - Generated schedules
-- Purpose: Store AI-generated timetables + personalTT
-- =====================================================
CREATE TABLE timetables (
    id INT PRIMARY KEY AUTO_INCREMENT,
    timetable_code VARCHAR(20) UNIQUE NOT NULL,  -- CSE_SEM3_2025W1
    semester INT NOT NULL,
    generated_for ENUM('department', 'personal') NOT NULL,
    user_id VARCHAR(20),  -- NULL for department, USN/EmpID for personal
    json_schedule JSON NOT NULL,  -- Full timetable structure
    pdf_path VARCHAR(255),  -- /exports/CSE_SEM3_2025W1.pdf
    ics_path VARCHAR(255),  -- /exports/personal_1BM21CS001.ics
    status ENUM('draft', 'final', 'published') DEFAULT 'draft',
    conflicts JSON,  -- [{"slot":"Mon10-12","room":"LAB1","reason":"Double booked"}]
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='AI-generated timetables';

-- =====================================================
-- 6. BOOKINGS TABLE - Room reservations
-- Purpose: Occupancy tracking + self-service booking
-- =====================================================
CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id VARCHAR(20) UNIQUE NOT NULL,
    user_id VARCHAR(20) NOT NULL,  -- Who booked (USN/EmpID)
    room_code VARCHAR(10) NOT NULL,
    course_code VARCHAR(10),
    slot_start TIME NOT NULL,  -- 10:00:00
    slot_end TIME NOT NULL,    -- 12:00:00
    day_of_week ENUM('Mon','Tue','Wed','Thu','Fri','Sat') NOT NULL,
    purpose VARCHAR(100),  -- 'Regular Class', 'Guest Lecture', 'Lab Practice'
    status ENUM('confirmed', 'cancelled', 'request') DEFAULT 'request',
    approved_by VARCHAR(20),  -- HOD/LabStaff ID
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Room occupancy + booking system';

-- Sample data
INSERT INTO bookings (booking_id, user_id, room_code, slot_start, slot_end, day_of_week, purpose, status) VALUES
('BK001', 'CSE001', 'CSE101', '10:00:00', '12:00:00', 'Mon', 'DS Theory', 'confirmed'),
('BK002', 'CSE002', 'LAB1', '14:00:00', '16:00:00', 'Mon', 'OS Lab', 'confirmed');

-- =====================================================
-- 7. INDEXES - Performance for workshop queries
-- =====================================================
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_user_id ON users(user_id);
CREATE INDEX idx_courses_semester ON courses(semester);
CREATE INDEX idx_rooms_type ON rooms(room_type);
CREATE INDEX idx_bookings_room_day ON bookings(room_code, day_of_week, slot_start);

-- =====================================================
-- VERIFICATION QUERIES - Test your schema
-- =====================================================
-- Check everything works:
-- SELECT COUNT(*) FROM users;     -- 4
-- SELECT COUNT(*) FROM courses;   -- 3  
-- SELECT COUNT(*) FROM rooms;     -- 4
-- SELECT COUNT(*) FROM bookings;  -- 2

-- =====================================================
-- STUDENT TASKS:
-- 1. Run: mysql -u root < database/schema.sql
-- 2. Verify: SELECT * FROM users LIMIT 5;
-- 3. Application ensures: No student in 2 rooms same time
-- =====================================================

-- 👥 users:        Student/Faculty/HOD login + permissions
-- 📚 courses:      DS/OS/CN subjects for scheduling
-- 👨‍🏫 faculty:     Teacher availability constraints
-- 🏛️  rooms:        CSE101/LAB1 physical inventory
-- 📅 timetables:   AI-generated schedules (JSON + PDF/ICS)
-- 🗓️  bookings:    Real-time occupancy tracking
