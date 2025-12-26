-- =====================================================
-- VIVEKA TEST DATA - AI Evaluation + Plagiarism Detection
-- Run: mysql -u root -p viveka_db < test-data/viveka_test_data.sql
-- =====================================================

USE viveka_db;

-- Clear existing data (safe for repeated runs)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE users;
TRUNCATE TABLE tests;
TRUNCATE TABLE submissions;
TRUNCATE TABLE evaluations;
TRUNCATE TABLE plagiarism_reports;
SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- 1. USERS (Students + Faculty)
-- =====================================================
INSERT INTO users (usn, name, role, semester, section) VALUES
-- Students (Section A)
('1BM21CS001', 'Alice Rani', 'student', 3, 'A'),
('1BM21CS002', 'Bob Kumar', 'student', 3, 'A'),
('1BM21CS003', 'Chitra Devi', 'student', 3, 'A'),
('1BM21CS004', 'David Raj', 'student', 3, 'A'),
-- Faculty
('CSE001', 'Dr. Rao', 'faculty', NULL, NULL),
('CSE002', 'Prof. Sharma', 'faculty', NULL, NULL),
('CSEHOD', 'Prof. Murthy', 'hod', NULL, NULL);

-- =====================================================
-- 2. TESTS/ASSIGNMENTS (5 Active Labs + Programs)
-- =====================================================
INSERT INTO tests (test_id, title, subject_code, max_marks, status, submission_deadline) VALUES
('LAB1_DS', 'Array Operations Lab', 'CS301', 50, 'active', '2025-01-30 23:59:59'),
('LAB2_LL', 'Linked List Implementation', 'CS301', 50, 'active', '2025-02-06 23:59:59'),
('PROG1_ARRAYS', 'Array Algorithm Assignment', 'CS301', 30, 'active', '2025-01-28 23:59:59'),
('LAB3_OS', 'Process Scheduling', 'CS303', 40, 'active', '2025-02-10 23:59:59'),
('PROG2_TREES', 'Binary Tree Operations', 'CS301', 40, 'closed', '2025-01-25 23:59:59');

-- =====================================================
-- 3. STUDENT SUBMISSIONS (15 submissions for dashboard)
-- =====================================================
INSERT INTO submissions (submission_id, usn, test_id, file_type, status, ai_score, submitted_at) VALUES
-- Alice - High scores
('SUB001', '1BM21CS001', 'LAB1_DS', 'code_python', 'evaluated', 82.5, '2025-01-28 10:30:00'),
('SUB002', '1BM21CS001', 'PROG1_ARRAYS', 'code_python', 'evaluated', 88.0, '2025-01-27 15:45:00'),
('SUB003', '1BM21CS001', 'LAB2_LL', 'code_python', 'processing', NULL, '2025-02-05 09:15:00'),
-- Bob - Mixed performance  
('SUB004', '1BM21CS002', 'LAB1_DS', 'code_python', 'evaluated', 65.0, '2025-01-28 11:20:00'),
('SUB005', '1BM21CS002', 'PROG1_ARRAYS', 'code_python', 'evaluated', 45.5, '2025-01-27 16:10:00'),
-- Chitra - Plagiarism flagged
('SUB006', '1BM21CS003', 'LAB1_DS', 'code_python', 'evaluated', 92.5, '2025-01-28 10:45:00'),
('SUB007', '1BM21CS004', 'LAB1_DS', 'code_python', 'evaluated', 91.8, '2025-01-28 10:50:00');

-- =====================================================
-- 4. AI EVALUATIONS (Detailed scoring data)
-- =====================================================
INSERT INTO evaluations (submission_id, ai_score, ai_feedback, ai_confidence, faculty_score, final_score) VALUES
('SUB001', 82.5, 'Good algorithm implementation. Missing edge case for empty array.', 0.92, 85.0, 85.0),
('SUB002', 88.0, 'Excellent! All test cases passed. Optimal time complexity.', 0.95, NULL, 88.0),
('SUB004', 65.0, 'Basic implementation correct but inefficient O(n^2) solution.', 0.88, 68.0, 68.0),
('SUB005', 45.5, 'Multiple syntax errors. Logic incorrect for rotation.', 0.85, NULL, 45.5),
('SUB006', 92.5, 'Perfect implementation. Production-ready code.', 0.97, NULL, 92.5);

-- =====================================================
-- 5. PLAGIARISM REPORTS (Realistic similarity scores)
-- =====================================================
INSERT INTO plagiarism_reports (submission_id, compared_with, similarity_score, match_type, flagged, review_status) VALUES
-- SUB006 vs SUB007 - High plagiarism (Chitra copied from David)
('SUB006', 'SUB007', 78.5, 'code_blocks', TRUE, 'confirmed'),
('SUB007', 'SUB006', 78.5, 'code_blocks', TRUE, 'confirmed'),
-- SUB004 vs internet source - Medium plagiarism
('SUB004', 'geeksforgeeks.org/array-rotation', 35.2, 'paraphrased', TRUE, 'pending'),
('SUB004', 'github.com/student/array.py', 42.8, 'exact_match', TRUE, 'pending'),
-- SUB001 - Clean (no plagiarism)
('SUB001', 'SUB002', 12.5, 'common_patterns', FALSE, 'cleared'),
('SUB002', 'SUB001', 12.5, 'common_patterns', FALSE, 'cleared');

-- =====================================================
-- 6. CLASS ANALYTICS DATA (For faculty dashboard)
-- =====================================================
INSERT INTO class_analytics (test_id, avg_ai_score, plagiarism_rate, top_performers, flagged_submissions) VALUES
('LAB1_DS', 78.2, 0.12, '["1BM21CS003","1BM21CS001"]', 3),
('PROG1_ARRAYS', 72.5, 0.08, '["1BM21CS001"]', 1);

-- =====================================================
-- VERIFICATION QUERIES (Streamlit will see these!)
-- =====================================================
SELECT '✅ VIVEKA TEST DATA LOADED SUCCESSFULLY!' as status;
SELECT '📊 SUBMISSIONS' as section, COUNT(*) as count FROM submissions;
SELECT '🤖 EVALUATIONS' as section, COUNT(*) as count FROM evaluations; 
SELECT '🔍 PLAGIARISM REPORTS' as section, COUNT(*) as count FROM plagiarism_reports;
SELECT '📋 ACTIVE TESTS' as section, COUNT(*) as count FROM tests WHERE status = 'active';
SELECT submission_id, usn, ai_score, status FROM submissions ORDER BY submitted_at DESC LIMIT 5;
SELECT '🚀 Ready for Streamlit UI testing!' as final_status;
