-- =====================================================
-- PRABODHA TEST DATA - Adaptive Learning + Quizzes
-- Run: mysql -u root -p prabodha_db < test-data/prabodha_test_data.sql
-- =====================================================

USE prabodha_db;

-- Clear existing data (safe for repeated runs)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE users;
TRUNCATE TABLE topics;
TRUNCATE TABLE quizzes;
TRUNCATE TABLE quiz_attempts;
TRUNCATE TABLE recommendations;
SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- 1. USERS (Students + Faculty)
-- =====================================================
INSERT INTO users (usn, name, role, semester, section) VALUES
-- Semester 3 Section A
('1BM21CS001', 'Alice Rani', 'student', 3, 'A'),
('1BM21CS002', 'Bob Kumar', 'student', 3, 'A'),
('1BM21CS003', 'Chitra Devi', 'student', 3, 'A'),
('1BM21CS004', 'David Raj', 'student', 3, 'B'),
-- Faculty
('CSE001', 'Dr. Rao', 'faculty', NULL, NULL),
('CSE002', 'Prof. Sharma', 'faculty', NULL, NULL);

-- =====================================================
-- 2. TOPICS (CS301 + CS303 Learning Content)
-- =====================================================
INSERT INTO topics (topic_id, subject_code, topic_name, semester, difficulty, estimated_hours, resources, created_by) VALUES
-- CS301 Data Structures Topics
('TOPIC_CS301_ARRAYS', 'CS301', 'Arrays & Operations', 3, 'easy', 2.0, 
 '[{"type":"video","title":"Array Basics","url":"youtube.com/array-basics"},{"type":"pdf","title":"Array Notes","url":"/resources/arrays.pdf"}]', 'CSE001'),
('TOPIC_CS301_LINKEDLIST', 'CS301', 'Linked Lists', 3, 'medium', 4.0, 
 '[{"type":"video","title":"Singly Linked List","url":"youtube.com/linkedlist"},{"type":"practice","title":"10 Problems","url":"gfg.com/linkedlist"}]', 'CSE001'),
('TOPIC_CS301_TREES', 'CS301', 'Binary Trees & BST', 3, 'hard', 6.0, 
 '[{"type":"video","title":"Tree Traversal","url":"youtube.com/trees"},{"type":"pdf","title":"Tree Notes","url":"/resources/trees.pdf"}]', 'CSE002'),
('TOPIC_CS301_STACKS', 'CS301', 'Stacks & Queues', 3, 'medium', 3.0, 
 '[{"type":"video","title":"Stack Operations","url":"youtube.com/stacks"}]', 'CSE001'),

-- CS303 Operating Systems Topics
('TOPIC_CS303_PROCESSES', 'CS303', 'Processes & Threads', 3, 'medium', 4.0, 
 '[{"type":"reading","title":"OS Chapter 3","url":"/resources/os-ch3.pdf"}]', 'CSE002'),
('TOPIC_CS303_SCHEDULING', 'CS303', 'CPU Scheduling', 3, 'hard', 5.0, 
 '[{"type":"video","title":"Scheduling Algorithms","url":"youtube.com/scheduling"}]', 'CSE002');

-- =====================================================
-- 3. AI-GENERATED QUIZZES (Personalized quizzes)
-- =====================================================
INSERT INTO quizzes (quiz_id, usn, topic_id, question_count, questions, difficulty_mix, generated_at) VALUES
('QUIZ_1BM21CS001_ARRAYS_001', '1BM21CS001', 'TOPIC_CS301_ARRAYS', 5, 
 '[{"q":"Array index starts from?","options":["0","1"],"ans":0},{"q":"Time complexity of array access?","options":["O(1)","O(n)"],"ans":0},{"q":"Dynamic array in C++?","options":["vector","array"],"ans":0},{"q":"Array size declaration?","options":["fixed","dynamic"],"ans":"fixed"},{"q":"2D array declaration?","options":["int arr[3][4]","int arr[3,4]"],"ans":0}]', 
 '{"easy":3,"medium":1,"hard":1}', '2025-01-25 10:30:00'),

('QUIZ_1BM21CS002_ARRAYS_001', '1BM21CS002', 'TOPIC_CS301_ARRAYS', 5, 
 '[{"q":"Array index starts from?","options":["0","1"],"ans":0},{"q":"Time complexity of array access?","options":["O(1)","O(n)"],"ans":0},{"q":"Which is faster?","options":["Array","LinkedList"],"ans":0},{"q":"Array insertion complexity?","options":["O(n)","O(1)"],"ans":0},{"q":"Multi-dimensional array?","options":["Yes","No"],"ans":0}]', 
 '{"easy":2,"medium":2,"hard":1}', '2025-01-25 11:15:00');

-- =====================================================
-- 4. QUIZ ATTEMPTS (Performance tracking)
-- =====================================================
INSERT INTO quiz_attempts (attempt_id, usn, quiz_id, score, correct_answers, total_questions, weak_areas, time_taken_seconds, attempted_at) VALUES
('ATT_1BM21CS001_ARRAYS_001', '1BM21CS001', 'QUIZ_1BM21CS001_ARRAYS_001', 80.00, 4, 5, '["time_complexity"]', 1200, '2025-01-25 10:45:00'),
('ATT_1BM21CS002_ARRAYS_001', '1BM21CS002', 'QUIZ_1BM21CS002_ARRAYS_001', 60.00, 3, 5, '["time_complexity","2d_arrays"]', 1800, '2025-01-25 11:45:00'),
('ATT_1BM21CS001_TREES_001', '1BM21CS001', 'QUIZ_1BM21CS001_TREES_001', 72.50, 6, 8, '["tree_traversal"]', 2400, '2025-01-28 14:30:00');

-- =====================================================
-- 5. RECOMMENDATIONS (Personalized learning paths)
-- =====================================================
INSERT INTO recommendations (rec_id, usn, topic_id, weak_area, resource_type, resource_title, resource_url, priority, viewed, recommended_at) VALUES
-- Alice's recommendations
('REC_1BM21CS001_TC_001', '1BM21CS001', 'TOPIC_CS301_ARRAYS', 'time_complexity', 'video', 'Big O Notation Explained', 'youtube.com/bigO-notation', 1, FALSE, '2025-01-25 10:50:00'),
('REC_1BM21CS001_TC_002', '1BM21CS001', 'TOPIC_CS301_ARRAYS', 'time_complexity', 'practice', '10 Time Complexity Problems', 'practice.geeksforgeeks.org/time-complexity', 2, FALSE, '2025-01-25 10:50:00'),
('REC_1BM21CS001_ARR_001', '1BM21CS001', 'TOPIC_CS301_ARRAYS', '2d_arrays', 'reading', 'Array Notes Chapter 2', '/resources/arrays-ch2.pdf', 3, TRUE, '2025-01-25 10:50:00'),

-- Bob's recommendations (higher priority issues)
('REC_1BM21CS002_TC_001', '1BM21CS002', 'TOPIC_CS301_ARRAYS', 'time_complexity', 'video', 'Big O Notation for Beginners', 'youtube.com/bigO-beginners', 1, FALSE, '2025-01-25 11:50:00'),
('REC_1BM21CS002_2D_001', '1BM21CS002', 'TOPIC_CS301_ARRAYS', '2d_arrays', 'practice', '20 2D Array Problems', 'gfg.com/2d-arrays', 1, FALSE, '2025-01-25 11:50:00');

-- =====================================================
-- VERIFICATION QUERIES (Streamlit will see these!)
-- =====================================================
SELECT '✅ PRABODHA TEST DATA LOADED SUCCESSFULLY!' as status;
SELECT '📚 TOPICS' as section, COUNT(*) as count FROM topics;
SELECT '❓ QUIZZES' as section, COUNT(*) as count FROM quizzes;
SELECT '📊 ATTEMPTS' as section, COUNT(*) as count FROM quiz_attempts;
SELECT '💡 RECOMMENDATIONS' as section, COUNT(*) as count FROM recommendations WHERE viewed = FALSE;
SELECT '🎓 SAMPLE TOPIC' as section, topic_id, topic_name, difficulty FROM topics LIMIT 3;
SELECT '📝 SAMPLE QUIZ' as section, quiz_id, usn, question_count FROM quizzes LIMIT 2;
SELECT '📈 SAMPLE ATTEMPT' as section, usn, score, weak_areas FROM quiz_attempts LIMIT 3;
SELECT '🚀 Ready for Streamlit UI testing! Take CS301 Arrays quiz!' as final_status;
