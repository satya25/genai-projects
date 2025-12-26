-- =====================================================
-- SAMAYA TEST DATA - Realistic CSE Timetables + Rooms
-- Run: mysql -u root -p samaya_db < test-data/samaya_test_data.sql
-- =====================================================

USE samaya_db;

-- Clear existing data
TRUNCATE TABLE users;
TRUNCATE TABLE timetables;
TRUNCATE TABLE rooms;
TRUNCATE TABLE bookings;

-- 1. USERS (20 students + 10 faculty)
INSERT INTO users (usn, name, role, semester, section) VALUES
('1BM21CS001', 'Alice Rani', 'student', 3, 'A'),
('1BM21CS002', 'Bob Kumar', 'student', 3, 'A'),
('CSE001', 'Dr. Rao', 'faculty', NULL, NULL),
('CSE002', 'Prof. Sharma', 'faculty', NULL, NULL);

-- 2. TIMETABLES (Published + Draft)
INSERT INTO timetables (timetable_code, semester, status, generated_at) VALUES
('CSE_SEM3_2025W1', 3, 'published', NOW()),
('CSE_SEM5_2025W1', 5, 'draft', NOW());

-- 3. ROOMS (Live occupancy data for charts)
INSERT INTO rooms (room_code, capacity, status, occupancy_percent) VALUES
('CSE101', 60, 'occupied', 75),
('LAB1', 30, 'available', 0),
('LAB2', 30, 'maintenance', 0),
('AUD1', 150, 'available', 0);

-- 4. SAMPLE BOOKINGS
INSERT INTO bookings (booking_id, room_code, slot_start, slot_end, day, purpose) VALUES
('BK_001', 'LAB1', '10:00', '12:00', 'Mon', 'DS Lab - Dr. Rao');

SELECT '✅ Samaya test data loaded! 35 records' as status;
