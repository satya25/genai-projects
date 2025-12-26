-- =====================================================
-- YOJANA_DB - Intelligent Question Paper Generation
-- CSE Department Question Bank (Phase I: MVP)
-- =====================================================
-- NO FOREIGN KEYS - Application logic handles integrity
-- MySQL 8.0+ (XAMPP Compatible)
-- =====================================================

/*!40101 SET NAMES utf8mb4 */;

-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE IF NOT EXISTS yojana_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE yojana_db;

-- =====================================================
-- 1. USERS TABLE - Faculty + Exam admins
-- Purpose: Blueprint creation + paper approval
-- =====================================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id VARCHAR(10) UNIQUE NOT NULL,   -- CSE001, CSEHOD
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role ENUM('faculty', 'hod', 'exam_admin') NOT NULL,
    specialization VARCHAR(50),           -- Data Structures, OS, etc.
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Faculty + exam office access';

INSERT INTO users (emp_id, name, email, role, specialization) VALUES
('CSE001', 'Dr. Rao', 'rao@cse', 'faculty', 'Data Structures'),
('CSE002', 'Prof. Patel', 'patel@cse', 'faculty', 'Operating Systems'),
('CSEHOD', 'Prof. Sharma', 'hod@cse', 'hod', NULL),
('EXAM01', 'Exam Admin', 'exam@cse', 'exam_admin', NULL);

-- =====================================================
-- 2. SUBJECTS TABLE - CSE courses (10+ subjects)
-- Purpose: Question organization by subject
-- =====================================================
CREATE TABLE subjects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    subject_code VARCHAR(10) UNIQUE NOT NULL,  -- CS301, CS303
    subject_name VARCHAR(100) NOT NULL,
    semester INT NOT NULL,
    credits INT NOT NULL,
    total_chapters INT NOT NULL,              -- 5 chapters per subject
    created_by VARCHAR(10) NOT NULL,          -- Faculty emp_id
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='CSE subjects for question bank';

INSERT INTO subjects (subject_code, subject_name, semester, credits, total_chapters, created_by) VALUES
('CS301', 'Data Structures', 3, 4, 5, 'CSE001'),
('CS303', 'Operating Systems', 3, 4, 6, 'CSE002'),
('CS305', 'Computer Networks', 3, 4, 5, 'CSE001');

-- =====================================================
-- 3. QUESTIONS TABLE - 1K+ tagged question bank (CORE)
-- Purpose: AI question selection source
-- =====================================================
CREATE TABLE questions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    question_id VARCHAR(20) UNIQUE NOT NULL,  -- Q_CS301_001
    subject_code VARCHAR(10) NOT NULL,
    chapter_number INT NOT NULL,
    question_text LONGTEXT NOT NULL,
    question_type ENUM('mcq', 'short_answer', 'long_answer', 'code', 'diagram') NOT NULL,
    marks INT NOT NULL,                       -- 2, 5, 10 marks
    difficulty ENUM('easy', 'medium', 'hard') NOT NULL,
    bloom_level ENUM('L1','L2','L3','L4','L5','L6') NOT NULL,  -- Remembering→Creating
    co_alignment VARCHAR(50),                 -- CO1, CO2, CO3 (Course Outcome)
    model_answer LONGTEXT,
    tags JSON,                                -- ["arrays", "sorting", "time_complexity"]
    usage_count INT DEFAULT 0,                -- Anti-repetition tracking
    last_used_semester INT NULL,
    created_by VARCHAR(10),
    auto_tagged BOOLEAN DEFAULT FALSE,        -- AI vs manual tagging
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='1K+ question bank (tagged)';

INSERT INTO questions (question_id, subject_code, chapter_number, question_text, question_type, marks, difficulty, bloom_level, co_alignment, tags) VALUES
('Q_CS301_001', 'CS301', 1, 'Explain Array vs Linked List with example (2M)', 'short_answer', 2, 'easy', 'L2', 'CO1', '["arrays", "linked_list"]'),
('Q_CS301_002', 'CS301', 2, 'Implement Binary Search Tree insertion (10M)', 'code', 10, 'hard', 'L4', 'CO3', '["trees", "bst"]'),
('Q_CS303_001', 'CS303', 1, 'What is Process vs Thread? (2M)', 'mcq', 2, 'easy', 'L1', 'CO1', '["processes", "threads"]');

-- =====================================================
-- 4. BLUEPRINTS TABLE - Faculty exam blueprints
-- Purpose: Blueprint → Paper generation input
-- =====================================================
CREATE TABLE blueprints (
    id INT PRIMARY KEY AUTO_INCREMENT,
    blueprint_id VARCHAR(20) UNIQUE NOT NULL,  -- BP_CS301_MID1_2025W1
    subject_code VARCHAR(10) NOT NULL,
    exam_type ENUM('mid1', 'mid2', 'endsem') NOT NULL,
    total_marks INT NOT NULL,
    created_by VARCHAR(10) NOT NULL,          -- Faculty emp_id
    sections JSON NOT NULL,                   -- [{"name":"A","questions":5,"marks":2}]
    difficulty_mix JSON NOT NULL,             -- {"easy":0.3,"medium":0.5,"hard":0.2}
    chapter_coverage JSON,                    -- {"ch1":2,"ch2":1,"ch3":2}
    status ENUM('draft', 'approved', 'used') DEFAULT 'draft',
    approved_by VARCHAR(10) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Faculty blueprints';

INSERT INTO blueprints (blueprint_id, subject_code, exam_type, total_marks, created_by, sections, difficulty_mix) VALUES
('BP_CS301_MID1_2025W1', 'CS301', 'mid1', 50, 'CSE001', '[{"name":"A","questions":5,"marks":2},{"name":"B","questions":3,"marks":10}]', '{"easy":0.3,"medium":0.5,"hard":0.2}');

-- =====================================================
-- 5. GENERATED_PAPERS TABLE - AI output tracking
-- Purpose: Paper variants + secure export tracking
-- =====================================================
CREATE TABLE generated_papers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    paper_id VARCHAR(20) UNIQUE NOT NULL,     -- PAPER_CS301_MID1_SETA
    blueprint_id VARCHAR(20) NOT NULL,
    set_name VARCHAR(5) NOT NULL,             -- A, B, C, D, E
    subject_code VARCHAR(10) NOT NULL,
    total_marks INT NOT NULL,
    questions_selected JSON NOT NULL,         -- [{"qid":"Q_CS301_001","marks":2}]
    compliance_status ENUM('perfect', 'warning', 'error') NOT NULL,
    compliance_details JSON,
    pdf_path VARCHAR(500),                    -- /exports/PAPER_CS301_MID1_SETA.pdf
    download_count INT DEFAULT 0,
    watermark_hash VARCHAR(64),               -- Security tracking
    expires_at DATETIME,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Generated papers + audit trail';

INSERT INTO generated_papers (paper_id, blueprint_id, set_name, subject_code, total_marks, questions_selected, compliance_status) VALUES
('PAPER_CS301_MID1_SETA', 'BP_CS301_MID1_2025W1', 'A', 'CS301', 50, '[{"qid":"Q_CS301_001","marks":2},{"qid":"Q_CS301_002","marks":10}]', 'perfect');

-- =====================================================
-- 6. PAPER_DOWNLOADS TABLE - Security audit
-- Purpose: Track who downloaded which paper
-- =====================================================
CREATE TABLE paper_downloads (
    id INT PRIMARY KEY AUTO_INCREMENT,
    paper_id VARCHAR(20) NOT NULL,
    downloaded_by VARCHAR(10) NOT NULL,     -- Faculty emp_id
    ip_address VARCHAR(45),
    user_agent TEXT,
    download_token VARCHAR(64) UNIQUE NOT NULL,  -- One-time use
    expires_at DATETIME NOT NULL,
    downloaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Paper access audit trail';

-- =====================================================
-- INDEXES - Performance for paper generation
-- =====================================================
CREATE INDEX idx_questions_subject_difficulty ON questions(subject_code, difficulty);
CREATE INDEX idx_questions_marks_type ON questions(marks, question_type);
CREATE INDEX idx_blueprints_subject_status ON blueprints(subject_code, status);
CREATE INDEX idx_generated_papers_blueprint ON generated_papers(blueprint_id);

-- =====================================================
-- VERIFICATION QUERIES - Test your schema
-- =====================================================
-- SELECT COUNT(*) FROM questions WHERE subject_code = 'CS301';  -- Question bank
-- SELECT COUNT(*) FROM blueprints;                             -- 1
-- SELECT COUNT(*) FROM generated_papers;                       -- 1
-- SELECT q.question_text FROM questions q JOIN generated_papers gp ON JSON_CONTAINS(gp.questions_selected, CONCAT('"qid":"', q.question_id, '"'), '$') LIMIT 5;

-- =====================================================
-- STUDENT TASKS:
-- 1. mysql -u root -p yojana_db < database/schema.sql
-- 2. Faculty: Blueprint → AI: Select questions → Generate PDF
-- 3. 5 sets (A-E) with 100% different questions
-- =====================================================

-- 👥 users:           Faculty blueprint creators
-- 📚 subjects:        CS301/DS organization  
-- ❓ questions:       1K+ tagged question bank (CORE)
-- 📐 blueprints:      Faculty specs (JSON: sections/difficulty)
-- 📄 generated_papers: AI papers + compliance tracking
-- 🔐 paper_downloads: Security audit trail
