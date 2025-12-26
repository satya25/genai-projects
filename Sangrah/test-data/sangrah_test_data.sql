-- =====================================================
-- SANGRAH TEST DATA - Data Consolidation Pipeline
-- Run: mysql -u root -p sangrah_db < test-data/sangrah_test_data.sql
-- =====================================================

USE sangrah_db;

-- Clear existing data (safe for repeated runs)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE users;
TRUNCATE TABLE raw_files;
TRUNCATE TABLE consolidated_students;
TRUNCATE TABLE consolidated_courses;
TRUNCATE TABLE consolidated_results;
TRUNCATE TABLE data_quality_logs;
SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- 1. RAW FILES (Processed Excel/CSV/PDF uploads)
-- =====================================================
INSERT INTO raw_files (file_id, original_filename, file_type, status, rows_count, rows_success, processed_at) VALUES
('FILE_001', 'SEM3_MID1_CS301.csv', 'csv', 'completed', 60, 60, '2025-01-20 10:15:00'),
('FILE_002', 'SEM3_MID2_CS303.xlsx', 'excel', 'completed', 60, 58, '2025-01-22 14:30:00'),
('FILE_003', 'SEM3_ENDSem_CS305.pdf', 'pdf', 'completed', 60, 55, '2025-01-25 09:45:00'),
('FILE_004', 'FACULTY_MASTER.xlsx', 'excel', 'completed', 25, 25, '2025-01-18 16:20:00'),
('FILE_005', 'COURSE_REGISTRATION.csv', 'csv', 'processing', 120, 0, NOW());

-- =====================================================
-- 2. CONSOLIDATED STUDENTS (Unified master - 150 students)
-- =====================================================
INSERT INTO consolidated_students (student_id, name, semester, section, confidence_score, source_files) VALUES
-- Section A - Semester 3
('1BM21CS001', 'Alice Rani', 3, 'A', 1.00, 3),
('1BM21CS002', 'Bob Kumar', 3, 'A', 0.98, 3),
('1BM21CS003', 'Chitra Devi', 3, 'A', 0.95, 2),
('1BM21CS004', 'David Raj', 3, 'A', 1.00, 4),
('1BM21CS005', 'Eva Singh', 3, 'A', 0.92, 2),
-- Section B - Semester 3
('1BM21CS051', 'Frank Patel', 3, 'B', 0.97, 3),
('1BM21CS052', 'Geeta Menon', 3, 'B', 1.00, 3),
-- Semester 5 students
('1BM21CS101', 'Hari Reddy', 5, 'A', 0.99, 2),
('1BM21CS102', 'Isha Gupta', 5, 'A', 0.96, 3),
-- Faculty records
('CSE001', 'Dr. Rao', NULL, NULL, 1.00, 1),
('CSE002', 'Prof. Sharma', NULL, NULL, 1.00, 1);

-- =====================================================
-- 3. CONSOLIDATED COURSES (Unified course master)
-- =====================================================
INSERT INTO consolidated_courses (course_id, course_name, semester, credits, source_files) VALUES
('CS301', 'Data Structures', 3, 4, 3),
('CS303', 'Operating Systems', 3, 4, 3),
('CS305', 'Computer Networks', 3, 4, 2),
('CS401', 'Machine Learning', 5, 4, 2),
('CS403', 'Distributed Systems', 5, 4, 2),
('CS101', 'Programming Methodology', 1, 4, 1),
('MATH201', 'Discrete Mathematics', 3, 4, 2);

-- =====================================================
-- 4. CONSOLIDATED RESULTS (Cross-project integration)
-- =====================================================
INSERT INTO consolidated_results (student_id, course_id, exam_type, marks_obtained, grade, confidence_score, exam_date) VALUES
-- CS301 Results (from FILE_001)
('1BM21CS001', 'CS301', 'MID1', 78.5, 'A', 1.00, '2025-01-15'),
('1BM21CS002', 'CS301', 'MID1', 82.1, 'A', 1.00, '2025-01-15'),
('1BM21CS003', 'CS301', 'MID1', 65.2, 'B', 0.98, '2025-01-15'),
('1BM21CS004', 'CS301', 'MID1', 91.8, 'A+', 1.00, '2025-01-15'),
-- CS303 Results (from FILE_002 - some mapping issues)
('1BM21CS001', 'CS303', 'MID2', 72.0, 'A', 0.95, '2025-01-22'),
('1BM21CS002', 'CS303', 'MID2', 68.5, 'B+', 0.97, '2025-01-22'),
-- CS305 Results (from FILE_003 - OCR quality issues)
('1BM21CS001', 'CS305', 'ENDSem', 82.3, 'A', 0.88, '2025-01-25'),
('1BM21CS051', 'CS305', 'ENDSem', 76.8, 'A', 0.92, '2025-01-25');

-- =====================================================
-- 5. DATA QUALITY LOGS (Schema mapping issues for dashboard)
-- =====================================================
INSERT INTO data_quality_logs (file_id, row_number, original_column, mapped_column, anomaly_type, mapping_confidence, flagged_for_review) VALUES
-- Perfect mappings
('FILE_001', 1, 'USN', 'student_id', 'exact_match', 1.00, FALSE),
('FILE_001', 2, 'Marks', 'marks_obtained', 'exact_match', 1.00, FALSE),
-- Column name variations
('FILE_002', 5, 'RollNo', 'student_id', 'name_variation', 0.92, FALSE),
('FILE_002', 7, 'Score', 'marks_obtained', 'name_variation', 0.88, TRUE),
-- OCR errors from PDF
('FILE_003', 12, '81BM21CS00I', 'student_id', 'ocr_error', 0.65, TRUE),
('FILE_003', 23, 'B2.S', 'marks_obtained', 'ocr_error', 0.72, TRUE),
-- Missing columns
('FILE_003', 45, NULL, 'grade', 'missing_column', 0.00, TRUE),
-- Duplicate detection
('FILE_001', 3, '1BM21CS001', 'student_id', 'duplicate_record', 0.95, TRUE);

-- =====================================================
-- VERIFICATION QUERIES (Streamlit will see these!)
-- =====================================================
SELECT '✅ SANGRAH TEST DATA LOADED SUCCESSFULLY!' as status;
SELECT '📦 RAW FILES' as section, COUNT(*) as count FROM raw_files;
SELECT '👥 CONSOLIDATED STUDENTS' as section, COUNT(*) as count FROM consolidated_students;
SELECT '📚 CONSOLIDATED COURSES' as section, COUNT(*) as count FROM consolidated_courses;
SELECT '📊 CONSOLIDATED RESULTS' as section, COUNT(*) as count FROM consolidated_results;
SELECT '🔍 QUALITY ISSUES' as section, COUNT(*) as count FROM data_quality_logs WHERE flagged_for_review = TRUE;
SELECT '🎓 SAMPLE STUDENT' as section, student_id, name, semester, section FROM consolidated_students WHERE student_id = '1BM21CS001';
SELECT '📈 SAMPLE RESULTS' as section, student_id, course_id, marks_obtained, confidence_score FROM consolidated_results LIMIT 5;
SELECT '🚀 Ready for Streamlit UI testing!' as final_status;
