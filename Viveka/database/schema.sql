-- =====================================================
-- VIVEKA_DB - Automated CIE Evaluation System
-- CSE Department Database Schema (Phase I: MVP)
-- =====================================================
-- NO FOREIGN KEYS - Application logic handles integrity
-- MySQL 8.0+ (XAMPP Compatible)
-- =====================================================

/*!40101 SET NAMES utf8mb4 */;

-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE IF NOT EXISTS viveka_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE viveka_db;

-- =====================================================
-- 1. USERS TABLE - Students/Faculty/HOD
-- Purpose: Submission + Evaluation access control
-- =====================================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usn VARCHAR(20) UNIQUE NOT NULL,      -- 1BM21CS001 (students), CSE001 (faculty)
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role ENUM('student', 'faculty', 'hod', 'admin') NOT NULL,
    semester INT,                         -- Students only
    subject_specialization VARCHAR(50),   -- Faculty only
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='RBAC for submission/evaluation';

INSERT INTO users (usn, name, email, role, semester, subject_specialization) VALUES
('1BM21CS001', 'Alice Student', 'alice@stu.cse', 'student', 3, NULL),
('1BM21CS002', 'Bob Student', 'bob@stu.cse', 'student', 3, NULL),
('CSE001', 'Dr. Rao', 'rao@cse', 'faculty', NULL, 'Data Structures'),
('CSEHOD', 'Prof. Sharma', 'hod@cse', 'hod', NULL, NULL);

-- =====================================================
-- 2. TESTS TABLE - Faculty-created assignments/quizzes
-- Purpose: Assignment definitions + rubrics
-- =====================================================
CREATE TABLE tests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    test_id VARCHAR(20) UNIQUE NOT NULL,  -- LAB1_DS, QUIZ1_OS, ASSIGN1_CN
    title VARCHAR(200) NOT NULL,
    subject_code VARCHAR(10) NOT NULL,    -- CS301, CS303
    semester INT NOT NULL,
    created_by VARCHAR(20) NOT NULL,      -- Faculty USN
    rubric_criteria JSON NOT NULL,        -- {"Code":40, "Logic":30, "Docs":30}
    max_marks INT NOT NULL,
    duration_minutes INT DEFAULT 60,
    submission_deadline DATETIME,
    status ENUM('draft', 'active', 'closed') DEFAULT 'draft',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Faculty test definitions';

INSERT INTO tests (test_id, title, subject_code, semester, created_by, rubric_criteria, max_marks) VALUES
('LAB1_DS', 'Dijkstra Implementation', 'CS301', 3, 'CSE001', '{"Code":40,"Logic":30,"Documentation":30}', 100),
('QUIZ1_OS', 'Process Scheduling', 'CS303', 3, 'CSE002', '{"Theory":50,"Examples":50}', 100);

-- =====================================================
-- 3. SUBMISSIONS TABLE - Student uploads
-- Purpose: Track text/code/image submissions
-- =====================================================
CREATE TABLE submissions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    submission_id VARCHAR(30) UNIQUE NOT NULL,
    usn VARCHAR(20) NOT NULL,
    test_id VARCHAR(20) NOT NULL,
    file_type ENUM('text', 'code_python', 'code_c', 'code_java', 'image_diagram', 'mixed') NOT NULL,
    file_path VARCHAR(500) NOT NULL,      -- /uploads/1BM21CS001_LAB1_DS.py
    file_size_bytes INT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending', 'evaluating', 'evaluated', 'faculty_override') DEFAULT 'pending'
) ENGINE=InnoDB COMMENT='Student submissions';

INSERT INTO submissions (submission_id, usn, test_id, file_type, file_path, file_size_bytes) VALUES
('SUB001', '1BM21CS001', 'LAB1_DS', 'code_python', '/uploads/1BM21CS001_LAB1_DS.py', 2456),
('SUB002', '1BM21CS002', 'LAB1_DS', 'code_python', '/uploads/1BM21CS002_LAB1_DS.py', 2789);

-- =====================================================
-- 4. EVALUATIONS TABLE - AI + Faculty scores
-- Purpose: Store evaluation results + feedback
-- =====================================================
CREATE TABLE evaluations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    submission_id VARCHAR(30) NOT NULL,
    ai_score DECIMAL(5,2),                -- 82.50 (AI calculated)
    ai_feedback TEXT,                     -- "Good BFS, fix edge cases"
    ai_confidence DECIMAL(3,2),           -- 0.92 (AI certainty)
    faculty_score DECIMAL(5,2) NULL,      -- NULL or overridden score
    faculty_feedback TEXT NULL,
    final_score DECIMAL(5,2),             -- ai_score or faculty_score
    evaluated_at TIMESTAMP NULL
) ENGINE=InnoDB COMMENT='AI + Faculty evaluation results';

INSERT INTO evaluations (submission_id, ai_score, ai_feedback, ai_confidence) VALUES
('SUB001', 82.50, 'Good BFS implementation. Missing edge cases in Dijkstra. Consider priority queue optimization.', 0.92),
('SUB002', 78.20, 'Correct logic but poor documentation. Add comments explaining time complexity.', 0.88);

-- =====================================================
-- 5. PLAGIARISM_REPORTS TABLE - Similarity detection
-- Purpose: Code/text originality tracking
-- =====================================================
CREATE TABLE plagiarism_reports (
    id INT PRIMARY KEY AUTO_INCREMENT,
    submission_id VARCHAR(30) NOT NULL,
    compared_with VARCHAR(30),            -- Other submission_id
    similarity_score DECIMAL(4,2),        -- 0.00-100.00%
    match_type ENUM('code_ast', 'text_tfidf', 'mixed') NOT NULL,
    flagged BOOLEAN DEFAULT FALSE,
    review_status ENUM('pending', 'cleared', 'confirmed') DEFAULT 'pending',
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Plagiarism detection results';

INSERT INTO plagiarism_reports (submission_id, compared_with, similarity_score, match_type, flagged) VALUES
('SUB002', 'SUB001', 25.50, 'code_ast', TRUE);

-- =====================================================
-- 6. RUBRICS TABLE - Faculty grading criteria
-- Purpose: Store evaluation standards
-- =====================================================
CREATE TABLE rubrics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    test_id VARCHAR(20) NOT NULL,
    criterion VARCHAR(50) NOT NULL,       -- Code, Logic, Documentation
    weight DECIMAL(4,2) NOT NULL,         -- 0.40 (40%)
    description TEXT,
    bloom_level ENUM('L1','L2','L3','L4','L5','L6')  -- Remembering to Creating
) ENGINE=InnoDB COMMENT='Grading rubrics';

INSERT INTO rubrics (test_id, criterion, weight, description, bloom_level) VALUES
('LAB1_DS', 'Code Quality', 0.40, 'Clean, readable Python code with proper functions', 'L3'),
('LAB1_DS', 'Algorithm Logic', 0.30, 'Correct Dijkstra implementation with edge cases', 'L4'),
('LAB1_DS', 'Documentation', 0.30, 'Comments explaining time/space complexity', 'L2');

-- =====================================================
-- INDEXES - Performance for evaluation queries
-- =====================================================
CREATE INDEX idx_submissions_usn_test ON submissions(usn, test_id);
CREATE INDEX idx_submissions_status ON submissions(status);
CREATE INDEX idx_evaluations_submission ON evaluations(submission_id);
CREATE INDEX idx_plagiarism_submission ON plagiarism_reports(submission_id);

-- =====================================================
-- VERIFICATION QUERIES - Test your schema
-- =====================================================
-- SELECT COUNT(*) FROM users;           -- 4
-- SELECT COUNT(*) FROM tests;           -- 2
-- SELECT COUNT(*) FROM submissions;     -- 2
-- SELECT s.usn, e.ai_score, pr.similarity_score 
-- FROM submissions s 
-- JOIN evaluations e ON s.submission_id = e.submission_id
-- LEFT JOIN plagiarism_reports pr ON s.submission_id = pr.submission_id;

-- =====================================================
-- STUDENT TASKS:
-- 1. mysql -u root -p viveka_db < database/schema.sql
-- 2. Faculty creates test → Students submit → AI evaluates → Faculty reviews
-- 3. App ensures: No double-submission per student per test
-- =====================================================


-- 👥 users:           Student/Faculty login + specialization
-- 📋 tests:           Faculty assignments + rubrics (JSON)
-- 📎 submissions:     Student uploads (code/text/images)
-- 🎯 evaluations:     AI scores + feedback + faculty overrides
-- 🚨 plagiarism_reports: Similarity detection + flagging
-- 📊 rubrics:         Grading criteria + Bloom's taxonomy
