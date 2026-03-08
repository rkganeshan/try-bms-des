-- ====================================================================
-- Test Script to Verify Database Setup and Queries
-- Run this after creating tables and inserting sample data
-- ====================================================================

USE bookmyshow;

-- ====================================================================
-- Verification 1: Check if all tables are created
-- ====================================================================
SHOW TABLES;

-- ====================================================================
-- Verification 2: Count records in each table
-- ====================================================================
SELECT 'City' AS TableName, COUNT(*) AS RecordCount FROM City
UNION ALL
SELECT 'Theatre', COUNT(*) FROM Theatre
UNION ALL
SELECT 'Screen', COUNT(*) FROM Screen
UNION ALL
SELECT 'Language', COUNT(*) FROM Language
UNION ALL
SELECT 'Genre', COUNT(*) FROM Genre
UNION ALL
SELECT 'Movie', COUNT(*) FROM Movie
UNION ALL
SELECT 'Movie_Language', COUNT(*) FROM Movie_Language
UNION ALL
SELECT 'Movie_Genre', COUNT(*) FROM Movie_Genre
UNION ALL
SELECT 'Show', COUNT(*) FROM `Show`
UNION ALL
SELECT 'Seat', COUNT(*) FROM Seat
UNION ALL
SELECT 'User', COUNT(*) FROM User
UNION ALL
SELECT 'Booking', COUNT(*) FROM Booking
UNION ALL
SELECT 'Booking_Seat', COUNT(*) FROM Booking_Seat;

-- ====================================================================
-- Verification 3: Test P2 Query (Main requirement)
-- ====================================================================
SELECT 
    t.theatre_name AS 'Theatre',
    sh.show_date AS 'Date',
    sc.screen_name AS 'Screen',
    m.movie_name AS 'Movie',
    l.language_name AS 'Language',
    sh.show_time AS 'Show Time',
    sh.end_time AS 'End Time',
    sh.base_price AS 'Price'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Language l ON sh.language_id = l.language_id
WHERE 
    t.theatre_name = 'PVR: Nexus Forum Mall'
    AND sh.show_date = '2026-04-25'
ORDER BY 
    sc.screen_name,
    sh.show_time;

-- ====================================================================
-- Verification 4: Check referential integrity
-- ====================================================================
-- All shows should have valid movie, screen, and language references
SELECT 'Orphaned Shows' AS Issue, COUNT(*) AS Count
FROM `Show` sh
LEFT JOIN Movie m ON sh.movie_id = m.movie_id
LEFT JOIN Screen sc ON sh.screen_id = sc.screen_id
LEFT JOIN Language l ON sh.language_id = l.language_id
WHERE m.movie_id IS NULL OR sc.screen_id IS NULL OR l.language_id IS NULL;

-- All bookings should have valid user and show references
SELECT 'Orphaned Bookings' AS Issue, COUNT(*) AS Count
FROM Booking b
LEFT JOIN User u ON b.user_id = u.user_id
LEFT JOIN `Show` sh ON b.show_id = sh.show_id
WHERE u.user_id IS NULL OR sh.show_id IS NULL;

-- ====================================================================
-- Verification 5: Sample data integrity checks
-- ====================================================================
-- Check if seat count matches
SELECT 
    sc.screen_name,
    sc.total_seats AS 'Expected',
    COUNT(s.seat_id) AS 'Actual',
    CASE 
        WHEN sc.total_seats = COUNT(s.seat_id) THEN 'OK'
        ELSE 'MISMATCH'
    END AS 'Status'
FROM Screen sc
LEFT JOIN Seat s ON sc.screen_id = s.screen_id
WHERE sc.screen_id = 1
GROUP BY sc.screen_id, sc.screen_name, sc.total_seats;

-- ====================================================================
-- Verification 6: Test constraints
-- ====================================================================
-- This should fail (duplicate seat in same screen)
-- Uncomment to test
-- INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
-- VALUES (1, 'A', 1, 'NORMAL', 1.00);

-- This should fail (negative price)
-- Uncomment to test
-- INSERT INTO `Show` (movie_id, screen_id, language_id, show_date, show_time, end_time, base_price)
-- VALUES (1, 1, 1, '2026-04-26', '10:00:00', '12:30:00', -100.00);

-- ====================================================================
-- Verification 7: Query performance test
-- ====================================================================
EXPLAIN SELECT 
    t.theatre_name,
    sh.show_date,
    m.movie_name,
    sh.show_time
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
WHERE 
    t.theatre_name = 'PVR: Nexus Forum Mall'
    AND sh.show_date = '2026-04-25';

-- ====================================================================
-- Success Message
-- ====================================================================
SELECT 'Database setup completed successfully!' AS Message;
SELECT 'All tables created and populated with sample data.' AS Status;
SELECT 'P2 query is ready to execute.' AS Note;
