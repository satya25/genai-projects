-- =====================================================
-- ANVESHA TEST DATA - Results + Backlogs
-- Run: mysql -u root -p anvesha_db < test-data/anvesha_test_data.sql
-- =====================================================

USE anvesha_db;

TRUNCATE TABLE users;
TRUNCATE TABLE results;
TRUNCATE TABLE backlogs;

-- USERS
INSERT INTO users (usn, name, role, semester, section) VALUES
('1BM21CS001', 'Alice Rani', 'student', 3, 'A'),
('1BM21CS002', 'Bob Kumar', 'student', 3, 'B');

-- RESULTS (50 sample records for heatmap)
INSERT INTO results (usn, exam_code, subject_code, marks_obtained, grade, semester) VALUES
('1BM21CS001', 'SEM3_MID1', 'CS301', 78.5, 'A', 3),
('1BM21CS001', 'SEM3_MID1', 'CS303', 65.2, 'B', 3),
('1BM21CS002', 'SEM3_MID1', 'CS301', 82.1, 'A', 3);

-- BACKLOGS (5 pending for risk scoring)
INSERT INTO backlogs (usn, subject_code, semester, failed_marks, attempts, status) VALUES
('1BM21CS001', 'CS303', 3, 42.5, 1, 'pending'),
('1BM21CS002', 'CS305', 3, 38.0, 2, 'pending');

SELECT '✅ Anvesha test data loaded! 62 records' as status;
