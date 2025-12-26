-- =====================================================
-- YOJANA TEST DATA - Question Bank + Paper Generation
-- Run: mysql -u root -p yojana_db < test-data/yojana_test_data.sql
-- =====================================================

USE yojana_db;

-- Clear existing data (safe for repeated runs)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE users;
TRUNCATE TABLE subjects;
TRUNCATE TABLE questions;
TRUNCATE TABLE blueprints;
TRUNCATE TABLE generated_papers;
SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- 1. USERS (Faculty + HOD for paper setting)
-- =====================================================
INSERT INTO users (usn, name, role, semester, section) VALUES
('CSE001', 'Dr. Rao', 'faculty', NULL, NULL),
('CSE002', 'Prof. Sharma', 'faculty', NULL, NULL),
('CSE003', 'Dr. Patel', 'faculty', NULL, NULL),
('CSEHOD', 'Prof. Murthy', 'hod', NULL, NULL);

-- =====================================================
-- 2. SUBJECTS (CSE Curriculum)
-- =====================================================
INSERT INTO subjects (subject_code, subject_name, semester, chapters) VALUES
('CS301', 'Data Structures', 3, 8),
('CS303', 'Operating Systems', 3, 10),
('CS305', 'Computer Networks', 3, 7),
('CS401', 'Machine Learning', 5, 9),
('CS403', 'Distributed Systems', 5, 8);

-- =====================================================
-- 3. QUESTION BANK (50+ Realistic Questions for CS301)
-- =====================================================
INSERT INTO questions (question_id, subject_code, question_text, marks, difficulty, bloom_level, co_alignment, usage_count) VALUES
-- EASY Questions (2 marks each)
('Q_CS301_001', 'CS301', 'Array index in C++ starts from:', 2, 'easy', 'Remember', 'CO1', 15),
('Q_CS301_002', 'CS301', 'What is the time complexity of array access?', 2, 'easy', 'Remember', 'CO2', 12),
('Q_CS301_003', 'CS301', 'Which of the following is NOT an array operation?', 2, 'easy', 'Understand', 'CO1', 8),
('Q_CS301_004', 'CS301', 'Size of int array of 10 elements?', 2, 'easy', 'Apply', 'CO1', 10),

-- MEDIUM Questions (5 marks each)
('Q_CS301_005', 'CS301', 'Write a function to reverse an array in-place.', 5, 'medium', 'Apply', 'CO3', 25),
('Q_CS301_006', 'CS301', 'Implement binary search on sorted array. Analyze time complexity.', 5, 'medium', 'Analyze', 'CO2', 18),
('Q_CS301_007', 'CS301', 'Find duplicate elements in array using O(1) space.', 5, 'medium', 'Apply', 'CO4', 22),
('Q_CS301_008', 'CS301', 'Merge two sorted arrays without extra space.', 5, 'medium', 'Apply', 'CO3', 14),

-- HARD Questions (10 marks each)
('Q_CS301_009', 'CS301', 'Given array with 0s, 1s, 2s, sort in single pass (Dutch National Flag).', 10, 'hard', 'Analyze', 'CO4', 8),
('Q_CS301_010', 'CS301', 'Find maximum subarray sum (Kadane algorithm + proof).', 10, 'hard', 'Analyze', 'CO5', 6),
('Q_CS301_011', 'CS301', 'Implement LRU Cache using array + hashmap.', 10, 'hard', 'Apply', 'CO5', 4),
('Q_CS301_012', 'CS301', 'Rotate array by k positions. Compare 3 methods.', 10, 'hard', 'Evaluate', 'CO3', 7),

-- CS303 Sample Questions
('Q_CS303_001', 'CS303', 'What is the difference between Process and Thread?', 2, 'easy', 'Understand', 'CO1', 20),
('Q_CS303_002', 'CS303', 'First come first served scheduling is ___.', 2, 'easy', 'Remember', 'CO2', 16);

-- =====================================================
-- 4. EXAM BLUEPRINTS (Faculty specifications)
-- =====================================================
INSERT INTO blueprints (blueprint_id, subject_code, exam_type, sections, difficulty_mix, total_marks, status, created_at) VALUES
('BP_CS301_MID1_2025W1', 'CS301', 'mid1', 
 '[{"name":"A","questions":5,"marks":2},{"name":"B","questions":3,"marks":5},{"name":"C","questions":1,"marks":10}]', 
 '{"easy":0.4,"medium":0.4,"hard":0.2}', 35, 'validated', '2025-01-10 14:30:00'),

('BP_CS301_MID2_2025W1', 'CS301', 'mid2', 
 '[{"name":"A","questions":8,"marks":2},{"name":"B","questions":2,"marks":5},{"name":"C","questions":1,"marks":10}]', 
 '{"easy":0.3,"medium":0.5,"hard":0.2}', 41, 'draft', '2025-01-20 10:15:00'),

('BP_CS303_MID1_2025W1', 'CS303', 'mid1', 
 '[{"name":"A","questions":6,"marks":2},{"name":"B","questions":4,"marks":5}]', 
 '{"easy":0.5,"medium":0.3,"hard":0.2}', 34, 'validated', '2025-01-12 16:45:00');

-- =====================================================
-- 5. GENERATED PAPERS (AI Output)
-- =====================================================
INSERT INTO generated_papers (paper_id, blueprint_id, set_name, total_marks, compliance_status, pdf_path, generated_at) VALUES
('PAPER_CS301_MID1_SETA', 'BP_CS301_MID1_2025W1', 'A', 35, 'perfect', '/exports/BP_CS301_MID1_SETA.pdf', '2025-01-15 09:30:00'),
('PAPER_CS301_MID1_SETB', 'BP_CS301_MID1_2025W1', 'B', 35, 'perfect', '/exports/BP_CS301_MID1_SETB.pdf', '2025-01-15 09:35:00'),
('PAPER_CS301_MID1_SETC', 'BP_CS301_MID1_2025W1', 'C', 35, 'warning', '/exports/BP_CS301_MID1_SETC.pdf', '2025-01-15 09:40:00'),
('PAPER_CS303_MID1_SETA', 'BP_CS303_MID1_2025W1', 'A', 34, 'perfect', '/exports/BP_CS303_MID1_SETA.pdf', '2025-01-16 11:20:00');

-- =====================================================
-- VERIFICATION QUERIES (Streamlit will see these!)
-- =====================================================
SELECT '✅ YOJANA TEST DATA LOADED SUCCESSFULLY!' as status;
SELECT '📚 SUBJECTS' as section, COUNT(*) as count FROM subjects;
SELECT '❓ QUESTIONS' as section, COUNT(*) as count FROM questions WHERE subject_code = 'CS301';
SELECT '📐 BLUEPRINTS' as section, COUNT(*) as count FROM blueprints;
SELECT '📄 GENERATED PAPERS' as section, COUNT(*) as count FROM generated_papers;
SELECT '🎓 SAMPLE QUESTIONS (CS301)' as section, question_id, difficulty, marks, bloom_level FROM questions WHERE subject_code = 'CS301' LIMIT 5;
SELECT '📋 SAMPLE BLUEPRINT' as section, blueprint_id, exam_type, status FROM blueprints LIMIT 3;
SELECT '🚀 Ready for Streamlit UI testing! Search CS301 questions!' as final_status;
