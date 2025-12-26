-- =====================================================
-- ANVESHA_DB - Intelligent Result Analysis & Backlog Tracking
-- CSE Department Database Schema (Phase I: MVP)
-- =====================================================
-- NO FOREIGN KEYS - Application logic handles integrity
-- MySQL 8.0+ (XAMPP Compatible)
-- =====================================================

/*!40101 SET NAMES utf8mb4 */;

-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE IF NOT EXISTS anvesha_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE anvesha_db;

-- =====================================================
-- 1. USERS TABLE - Students/Faculty/HOD access
-- Purpose: Authentication + Role-based dashboards
-- =====================================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usn VARCHAR(20) UNIQUE NOT NULL,      -- 1BM21CS001
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role ENUM('student', 'faculty', 'hod', 'admin') NOT NULL,
    semester INT,                         -- NULL for faculty
    section VARCHAR(5),                   -- A,B,C for students
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='RBAC users (Student/Faculty/HOD)';

INSERT INTO users (usn, name, email, role, semester, section) VALUES
('1BM21CS001', 'Alice Student', 'alice@stu.cse', 'student', 3, 'A'),
('1BM21CS002', 'Bob Student', 'bob@stu.cse', 'student', 3, 'A'),
('CSE001', 'Dr. Rao', 'rao@cse', 'faculty', NULL, NULL),
('CSEHOD', 'Prof. Sharma', 'hod@cse', 'hod', NULL, NULL);

-- =====================================================
-- 2. RESULTS TABLE - Exam marks + grades
-- Purpose: Raw exam data (Excel/PDF import)
-- =====================================================
CREATE TABLE results (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usn VARCHAR(20) NOT NULL,
    exam_code VARCHAR(20) NOT NULL,       -- SEM3_MID1, SEM3_ENDSEM
    subject_code VARCHAR(10) NOT NULL,    -- CS301, CS303
    semester INT NOT NULL,
    section VARCHAR(5),
    marks_obtained DECIMAL(5,2),
    max_marks DECIMAL(5,2),
    grade VARCHAR(5),                     -- A+, A, B, F
    exam_date DATE,
    imported_from VARCHAR(100),           -- Excel/PDF filename
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Raw exam results';

INSERT INTO results (usn, exam_code, subject_code, semester, section, marks_obtained, max_marks, grade) VALUES
('1BM21CS001', 'SEM3_MID1', 'CS301', 3, 'A', 78.5, 100, 'A'),
('1BM21CS001', 'SEM3_MID1', 'CS303', 3, 'A', 45.0, 100, 'F'),
('1BM21CS002', 'SEM3_MID1', 'CS301', 3, 'A', 82.0, 100, 'A');

-- =====================================================
-- 3. BACKLOGS TABLE - Failed subjects tracking
-- Purpose: Core backlog analysis + clearance tracking
-- =====================================================
CREATE TABLE backlogs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usn VARCHAR(20) NOT NULL,
    subject_code VARCHAR(10) NOT NULL,
    semester INT NOT NULL,
    section VARCHAR(5),
    failed_marks DECIMAL(5,2),
    attempts INT DEFAULT 1,               -- 1st attempt, 2nd attempt, etc.
    cleared_semester INT NULL,            -- NULL = pending, 5 = cleared in Sem-5
    cleared_marks DECIMAL(5,2) NULL,
    status ENUM('pending', 'cleared') DEFAULT 'pending',
    risk_score DECIMAL(3,2) DEFAULT 0.0,  -- AI-generated risk (0.0-1.0)
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Student backlogs + clearance tracking';

INSERT INTO backlogs (usn, subject_code, semester, section, failed_marks, attempts, status) VALUES
('1BM21CS001', 'CS303', 3, 'A', 45.0, 1, 'pending'),
('1BM21CS002', 'CS305', 3, 'A', 38.0, 1, 'pending');

-- =====================================================
-- 4. ANALYTICS TABLE - AI-generated insights
-- Purpose: Faculty/HOD dashboards (heatmaps, trends)
-- =====================================================
CREATE TABLE analytics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    semester INT NOT NULL,
    section VARCHAR(5),
    subject_code VARCHAR(10),
    metric VARCHAR(50) NOT NULL,          -- clearance_rate, avg_marks, risk_avg
    value DECIMAL(6,4),
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ai_agent VARCHAR(50)                  -- AnalyzerAgent, PredictorAgent
) ENGINE=InnoDB COMMENT='AI-generated insights';

INSERT INTO analytics (semester, section, subject_code, metric, value, ai_agent) VALUES
(3, 'A', 'CS301', 'clearance_rate', 0.95, 'AnalyzerAgent'),
(3, 'A', 'CS303', 'clearance_rate', 0.65, 'AnalyzerAgent');

-- =====================================================
-- 5. OCR_FILES TABLE - PDF processing tracking
-- Purpose: Track Excel/PDF imports + OCR status
-- =====================================================
CREATE TABLE ocr_files (
    id INT PRIMARY KEY AUTO_INCREMENT,
    filename VARCHAR(255) NOT NULL,
    file_type ENUM('excel', 'pdf_printed', 'pdf_handwritten') NOT NULL,
    rows_processed INT DEFAULT 0,
    rows_success INT DEFAULT 0,
    ocr_confidence DECIMAL(3,2) DEFAULT 0.0,
    status ENUM('pending', 'processing', 'completed', 'failed') DEFAULT 'pending',
    error_message TEXT,
    processed_at TIMESTAMP NULL
) ENGINE=InnoDB COMMENT='OCR pipeline tracking';

INSERT INTO ocr_files (filename, file_type, rows_processed, rows_success, ocr_confidence, status) VALUES
('SEM3_MID1_Results.xlsx', 'excel', 50, 48, 1.0, 'completed'),
('SEM3_ENDSEM_Scanned.pdf', 'pdf_printed', 45, 42, 0.93, 'completed');

-- =====================================================
-- INDEXES - Performance optimization
-- =====================================================
CREATE INDEX idx_results_usn_sem ON results(usn, semester);
CREATE INDEX idx_results_subject ON results(subject_code, semester);
CREATE INDEX idx_backlogs_usn ON backlogs(usn);
CREATE INDEX idx_backlogs_status ON backlogs(status);

-- =====================================================
-- VERIFICATION QUERIES - Test your schema
-- =====================================================
-- SELECT COUNT(*) FROM users;      -- 4
-- SELECT COUNT(*) FROM results;    -- 3
-- SELECT COUNT(*) FROM backlogs;   -- 2
-- SELECT * FROM backlogs WHERE status = 'pending';  -- Current backlogs

-- =====================================================
-- STUDENT TASKS:
-- 1. mysql -u root -p anvesha_db < database/schema.sql
-- 2. App ensures: USN exists before adding results
-- 3. Import Excel → Populate results → Auto-generate backlogs
-- =====================================================


-- 👥 users:       Student/Faculty login + section info
-- 📊 results:     Raw exam marks (Excel/PDF source)
-- 📉 backlogs:    Failed subjects + clearance tracking (CORE)
-- 📈 analytics:   AI insights for faculty dashboards
-- 🖼️  ocr_files:  Track PDF/Excel processing status
