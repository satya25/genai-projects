-- =====================================================
-- SANGRAH_DB - Intelligent Data Consolidation System
-- CSE Department Unified Data Repository (Phase I: MVP)
-- =====================================================
-- NO FOREIGN KEYS - Application logic handles integrity
-- MySQL 8.0+ (XAMPP Compatible)
-- =====================================================

/*!40101 SET NAMES utf8mb4 */;

-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE IF NOT EXISTS sangrah_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sangrah_db;

-- =====================================================
-- 1. USERS TABLE - Data analysts/faculty/admin
-- Purpose: Access control for data quality + dashboards
-- =====================================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(20) UNIQUE NOT NULL,  -- CSE001, ANALYST01, ADMIN01
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role ENUM('analyst', 'faculty', 'admin', 'hod') NOT NULL,
    department VARCHAR(10) DEFAULT 'CSE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Data access roles';

INSERT INTO users (user_id, name, email, role) VALUES
('CSE001', 'Dr. Rao', 'rao@cse', 'faculty'),
('ANALYST01', 'Data Analyst', 'analyst@cse', 'analyst'),
('ADMIN01', 'DB Admin', 'admin@cse', 'admin'),
('CSEHOD', 'Prof. Sharma', 'hod@cse', 'hod');

-- =====================================================
-- 2. RAW_FILES TABLE - Uploaded source files
-- Purpose: Track CSV/Excel/PDF/DOCX processing
-- =====================================================
CREATE TABLE raw_files (
    id INT PRIMARY KEY AUTO_INCREMENT,
    file_id VARCHAR(36) UNIQUE NOT NULL,  -- UUID for tracking
    original_filename VARCHAR(255) NOT NULL,
    file_type ENUM('csv', 'excel', 'pdf', 'docx', 'txt') NOT NULL,
    file_size_bytes BIGINT NOT NULL,
    rows_count INT,
    uploaded_by VARCHAR(20) NOT NULL,
    source_system VARCHAR(100),           -- ERP, ExamOffice, LMS
    status ENUM('uploaded', 'processing', 'completed', 'failed') DEFAULT 'uploaded',
    error_message TEXT,
    processed_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Source file tracking';

INSERT INTO raw_files (file_id, original_filename, file_type, file_size_bytes, rows_count, uploaded_by, status) VALUES
('uuid-1234', 'SEM3_MID1_Results.csv', 'csv', 15420, 150, 'CSE001', 'completed'),
('uuid-5678', 'Faculty_List.xlsx', 'excel', 28456, 35, 'ADMIN01', 'completed'),
('uuid-9012', 'Attendance_Scanned.pdf', 'pdf', 1256700, NULL, 'CSEHOD', 'processing');

-- =====================================================
-- 3. CONSOLIDATED_STUDENTS TABLE - Normalized student data
-- Purpose: Unified student master (from all sources)
-- =====================================================
CREATE TABLE consolidated_students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(20) UNIQUE NOT NULL,  -- 1BM21CS001 (normalized)
    usn VARCHAR(20) NOT NULL,               -- Original USN (may vary)
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    semester INT,
    section VARCHAR(5),
    department VARCHAR(10) DEFAULT 'CSE',
    enrollment_year YEAR,
    source_file_id VARCHAR(36),             -- Links to raw_files
    confidence_score DECIMAL(3,2) DEFAULT 1.0,  -- Schema mapping confidence
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Unified student master';

INSERT INTO consolidated_students (student_id, usn, name, email, semester, section, source_file_id, confidence_score) VALUES
('1BM21CS001', '1BM21CS001', 'Alice Student', 'alice@stu.cse', 3, 'A', 'uuid-1234', 1.0),
('1BM21CS002', '1BM21CS002', 'Bob Student', 'bob@stu.cse', 3, 'A', 'uuid-1234', 0.98);

-- =====================================================
-- 4. CONSOLIDATED_COURSES TABLE - Normalized subjects
-- Purpose: Unified course master across systems
-- =====================================================
CREATE TABLE consolidated_courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id VARCHAR(10) UNIQUE NOT NULL,  -- CS301 (normalized)
    course_code VARCHAR(10) NOT NULL,       -- Original code (may vary)
    course_name VARCHAR(100) NOT NULL,
    semester INT,
    credits INT,
    department VARCHAR(10) DEFAULT 'CSE',
    source_file_id VARCHAR(36),
    confidence_score DECIMAL(3,2) DEFAULT 1.0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Unified course master';

INSERT INTO consolidated_courses (course_id, course_code, course_name, semester, credits, source_file_id) VALUES
('CS301', 'CS301', 'Data Structures', 3, 4, 'uuid-1234'),
('CS303', 'CS303', 'Operating Systems', 3, 4, 'uuid-5678');

-- =====================================================
-- 5. CONSOLIDATED_RESULTS TABLE - Normalized exam data
-- Purpose: Unified results for Anvesha/Viveka integration
-- =====================================================
CREATE TABLE consolidated_results (
    id INT PRIMARY KEY AUTO_INCREMENT,
    result_id VARCHAR(36) UNIQUE NOT NULL,
    student_id VARCHAR(20) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    exam_type VARCHAR(20),                 -- MID1, ENDSEM, QUIZ
    marks_obtained DECIMAL(5,2),
    max_marks DECIMAL(5,2),
    grade VARCHAR(5),
    exam_date DATE,
    source_file_id VARCHAR(36),
    normalized BOOLEAN DEFAULT FALSE,
    confidence_score DECIMAL(3,2) DEFAULT 1.0,
    ingested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Unified exam results';

INSERT INTO consolidated_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, grade, source_file_id) VALUES
('res-001', '1BM21CS001', 'CS301', 'MID1', 78.50, 100, 'A', 'uuid-1234'),
('res-002', '1BM21CS002', 'CS301', 'MID1', 82.00, 100, 'A', 'uuid-1234');

-- =====================================================
-- 6. DATA_QUALITY_LOGS TABLE - Schema mapping + errors
-- Purpose: Track normalization quality + admin review
-- =====================================================
CREATE TABLE data_quality_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    file_id VARCHAR(36) NOT NULL,
    row_number INT,
    original_column VARCHAR(100),
    mapped_column VARCHAR(100),
    original_value TEXT,
    mapped_value TEXT,
    mapping_confidence DECIMAL(3,2),
    anomaly_type ENUM('format_error', 'missing_value', 'duplicate', 'outlier') NULL,
    flagged_for_review BOOLEAN DEFAULT FALSE,
    reviewed_by VARCHAR(20) NULL,
    reviewed_at TIMESTAMP NULL,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Data quality issues';

INSERT INTO data_quality_logs (file_id, row_number, original_column, mapped_column, original_value, mapped_value, mapping_confidence) VALUES
('uuid-1234', 15, 'RollNo', 'student_id', '1BM21CS001', '1BM21CS001', 1.0),
('uuid-1234', 23, 'RollNo', 'student_id', 'INVALID_USN', NULL, 0.20);

-- =====================================================
-- INDEXES - Performance for data queries
-- =====================================================
CREATE INDEX idx_raw_files_status ON raw_files(status);
CREATE INDEX idx_consolidated_students_student_id ON consolidated_students(student_id);
CREATE INDEX idx_consolidated_results_student_course ON consolidated_results(student_id, course_id);
CREATE INDEX idx_data_quality_file_row ON data_quality_logs(file_id, row_number);

-- =====================================================
-- VERIFICATION QUERIES - Test your schema
-- =====================================================
-- SELECT COUNT(*) FROM raw_files;           -- 3 files
-- SELECT COUNT(*) FROM consolidated_students; -- 2 students
-- SELECT COUNT(*) FROM consolidated_results;  -- 2 results
-- SELECT s.student_id, r.marks_obtained FROM consolidated_students s JOIN consolidated_results r ON s.student_id = r.student_id;

-- =====================================================
-- STUDENT TASKS:
-- 1. mysql -u root -p sangrah_db < database/schema.sql
-- 2. Upload CSV → raw_files → AI maps → consolidated_* tables
-- 3. App exposes APIs: /api/students, /api/results for Anvesha/etc
-- =====================================================

-- 👥 users:              Data analysts + faculty access
-- 📁 raw_files:          Track CSV/Excel/PDF uploads
-- 👨‍🎓 consolidated_students: Unified student master
-- 📚 consolidated_courses: Unified course master  
-- 📊 consolidated_results: Unified exam data (Anvesha/Viveka APIs)
-- 🔍 data_quality_logs:  Schema mapping issues + review queue

