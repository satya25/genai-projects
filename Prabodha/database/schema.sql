-- =====================================================
-- PRABODHA_DB - Adaptive Learning & Assessment System
-- CSE Department Learning Platform (Phase I: MVP)
-- =====================================================
-- NO FOREIGN KEYS - Application logic handles integrity
-- MySQL 8.0+ (XAMPP Compatible)
-- =====================================================

/*!40101 SET NAMES utf8mb4 */;

-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE IF NOT EXISTS prabodha_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE prabodha_db;

-- =====================================================
-- 1. USERS TABLE - Students + Faculty
-- Purpose: Personalized learning + class analytics
-- =====================================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usn VARCHAR(20) UNIQUE NOT NULL,      -- 1BM21CS001 (students), CSE001 (faculty)
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role ENUM('student', 'faculty', 'hod', 'admin') NOT NULL,
    semester INT,                         -- Students only
    section VARCHAR(5),                   -- A,B,C
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Learning platform users';

INSERT INTO users (usn, name, email, role, semester, section) VALUES
('1BM21CS001', 'Alice Student', 'alice@stu.cse', 'student', 3, 'A'),
('1BM21CS002', 'Bob Student', 'bob@stu.cse', 'student', 3, 'A'),
('CSE001', 'Dr. Rao', 'rao@cse', 'faculty', NULL, NULL),
('CSEHOD', 'Prof. Sharma', 'hod@cse', 'hod', NULL, NULL);

-- =====================================================
-- 2. TOPICS TABLE - Learning content organization
-- Purpose: "I studied Arrays" → Generate relevant quizzes
-- =====================================================
CREATE TABLE topics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    topic_id VARCHAR(20) UNIQUE NOT NULL,  -- TOPIC_CS301_ARRAYS
    subject_code VARCHAR(10) NOT NULL,     -- CS301
    topic_name VARCHAR(100) NOT NULL,      -- Arrays, Linked Lists, Trees
    semester INT NOT NULL,
    difficulty ENUM('easy', 'medium', 'hard') DEFAULT 'medium',
    estimated_hours DECIMAL(3,1) DEFAULT 2.0,
    resources JSON NOT NULL,               -- Video/reading links
    created_by VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Learning topics';

INSERT INTO topics (topic_id, subject_code, topic_name, semester, resources) VALUES
('TOPIC_CS301_ARRAYS', 'CS301', 'Arrays & Operations', 3, '[{"type":"video","title":"Array Basics","url":"youtube.com/abc"},{"type":"pdf","title":"Array Notes","url":"/resources/arrays.pdf"}]'),
('TOPIC_CS301_TREES', 'CS301', 'Binary Trees & BST', 3, '[{"type":"video","title":"Tree Traversal","url":"youtube.com/xyz"}]'),
('TOPIC_CS303_PROCESSES', 'CS303', 'Processes & Threads', 3, '[{"type":"reading","title":"OS Chapter 3","url":"/resources/os-ch3.pdf"}]');

-- =====================================================
-- 3. QUIZZES TABLE - AI-generated assessments
-- Purpose: Personalized quizzes after topic study
-- =====================================================
CREATE TABLE quizzes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quiz_id VARCHAR(30) UNIQUE NOT NULL,   -- QUIZ_1BM21CS001_ARRAYS_001
    usn VARCHAR(20) NOT NULL,
    topic_id VARCHAR(20) NOT NULL,
    question_count INT NOT NULL,
    questions JSON NOT NULL,               -- [{"q":"What is...?","options":[...],"ans":1}]
    difficulty_mix JSON,                   -- {"easy":2,"medium":2,"hard":1}
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at DATETIME
) ENGINE=InnoDB COMMENT='AI-generated personalized quizzes';

INSERT INTO quizzes (quiz_id, usn, topic_id, question_count, questions) VALUES
('QUIZ_1BM21CS001_ARRAYS_001', '1BM21CS001', 'TOPIC_CS301_ARRAYS', 5, '[{"q":"Array index starts from?","options":["0","1"],"ans":0},{"q":"Time complexity of array access?","options":["O(1)","O(n)"],"ans":0}]');

-- =====================================================
-- 4. QUIZ_ATTEMPTS TABLE - Student quiz performance
-- Purpose: Track scores + generate recommendations
-- =====================================================
CREATE TABLE quiz_attempts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    attempt_id VARCHAR(30) UNIQUE NOT NULL,
    usn VARCHAR(20) NOT NULL,
    quiz_id VARCHAR(30) NOT NULL,
    score DECIMAL(4,2) NOT NULL,           -- 72.50/100
    correct_answers INT NOT NULL,
    total_questions INT NOT NULL,
    weak_areas JSON,                       -- ["time_complexity","edge_cases"]
    time_taken_seconds INT,
    attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Quiz performance tracking';

INSERT INTO quiz_attempts (attempt_id, usn, quiz_id, score, correct_answers, total_questions, weak_areas) VALUES
('ATT_1BM21CS001_ARRAYS_001', '1BM21CS001', 'QUIZ_1BM21CS001_ARRAYS_001', 72.50, 3, 5, '["time_complexity"]');

-- =====================================================
-- 5. RECOMMENDATIONS TABLE - AI learning suggestions
-- Purpose: "Weak: Time Complexity → Watch these 3 videos"
-- =====================================================
CREATE TABLE recommendations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    rec_id VARCHAR(30) UNIQUE NOT NULL,
    usn VARCHAR(20) NOT NULL,
    topic_id VARCHAR(20),
    weak_area VARCHAR(100) NOT NULL,       -- time_complexity, edge_cases
    resource_type ENUM('video', 'reading', 'practice', 'tutor') NOT NULL,
    resource_title VARCHAR(200) NOT NULL,
    resource_url VARCHAR(500) NOT NULL,
    priority INT DEFAULT 1,                -- 1=High, 2=Medium, 3=Low
    viewed BOOLEAN DEFAULT FALSE,
    recommended_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Personalized learning recommendations';

INSERT INTO recommendations (rec_id, usn, weak_area, resource_type, resource_title, resource_url, priority) VALUES
('REC_1BM21CS001_TC_001', '1BM21CS001', 'time_complexity', 'video', 'Big O Notation Explained', 'youtube.com/bigO', 1),
('REC_1BM21CS001_TC_002', '1BM21CS001', 'time_complexity', 'practice', '10 Time Complexity Problems', 'practice.geeksforgeeks.org/tc', 2);

-- =====================================================
-- 6. CLASS_ANALYTICS TABLE - Faculty dashboards
-- Purpose: Section-wise performance heatmaps
-- =====================================================
CREATE TABLE class_analytics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    semester INT NOT NULL,
    section VARCHAR(5) NOT NULL,
    subject_code VARCHAR(10),
    topic_id VARCHAR(20),
    metric VARCHAR(50) NOT NULL,           -- avg_score, completion_rate, weak_topic
    value DECIMAL(5,4),
    student_count INT,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Class performance insights';

INSERT INTO class_analytics (semester, section, subject_code, topic_id, metric, value, student_count) VALUES
(3, 'A', 'CS301', 'TOPIC_CS301_ARRAYS', 'avg_score', 0.75, 25),
(3, 'A', 'CS301', 'TOPIC_CS301_TREES', 'completion_rate', 0.60, 25);

-- =====================================================
-- INDEXES - Performance for learning analytics
-- =====================================================
CREATE INDEX idx_quiz_attempts_usn ON quiz_attempts(usn);
CREATE INDEX idx_recommendations_usn_weak ON recommendations(usn, weak_area);
CREATE INDEX idx_topics_subject ON topics(subject_code);
CREATE INDEX idx_class_analytics_sem_section ON class_analytics(semester, section);

-- =====================================================
-- VERIFICATION QUERIES - Test your schema
-- =====================================================
-- SELECT COUNT(*) FROM topics;                 -- Learning topics
-- SELECT COUNT(*) FROM quiz_attempts;          -- 1
-- SELECT u.name, qa.score, r.resource_title 
-- FROM users u 
-- JOIN quiz_attempts qa ON u.usn = qa.usn 
-- JOIN recommendations r ON u.usn = r.usn;

-- =====================================================
-- STUDENT TASKS:
-- 1. mysql -u root -p prabodha_db < database/schema.sql
-- 2. Student: "Arrays studied" → AI quiz → Score 70% → 3 recommendations
-- 3. Faculty: Section A heatmap → "Trees weak 40%"
-- =====================================================

-- 👥 users:            Student learning profiles
-- 📖 topics:           Arrays/Trees content organization
-- ❓ quizzes:          AI-generated personalized quizzes (JSON)
-- 📊 quiz_attempts:    Performance tracking + weak areas
-- 💡 recommendations:  Targeted video/practice suggestions
-- 📈 class_analytics:  Faculty performance heatmaps
