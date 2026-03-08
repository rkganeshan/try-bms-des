-- ====================================================================
-- P2 SOLUTION: List all shows on a given date at a given theatre
-- along with their respective show timings
-- ====================================================================

USE bookmyshow;

-- ====================================================================
-- Query to list all shows on a specific date at a specific theatre
-- Parameters:
--   - Theatre: 'PVR: Nexus Forum Mall' (theatre_id = 1)
--   - Date: '2026-04-25'
-- ====================================================================

SELECT 
    t.theatre_name AS 'Theatre',
    s.show_date AS 'Date',
    m.movie_name AS 'Movie',
    m.rating AS 'Rating',
    m.dimension AS 'Dimension',
    l.language_name AS 'Language',
    sc.screen_name AS 'Screen',
    sh.show_time AS 'Show Time',
    sh.end_time AS 'End Time',
    CONCAT(
        FLOOR(m.duration_minutes / 60), 'h ',
        m.duration_minutes % 60, 'm'
    ) AS 'Duration',
    sh.base_price AS 'Base Price (₹)',
    CASE 
        WHEN sh.show_date = CURDATE() AND sh.show_time < CURTIME() THEN 'Past'
        WHEN COUNT(b.booking_id) >= sc.total_seats * 0.9 THEN 'Filling Fast'
        ELSE 'Available'
    END AS 'Status'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Language l ON sh.language_id = l.language_id
    LEFT JOIN Booking b ON sh.show_id = b.show_id 
        AND b.booking_status = 'CONFIRMED'
WHERE 
    t.theatre_name = 'PVR: Nexus Forum Mall'
    AND sh.show_date = '2026-04-25'
GROUP BY 
    sh.show_id,
    t.theatre_name,
    s.show_date,
    m.movie_name,
    m.rating,
    m.dimension,
    l.language_name,
    sc.screen_name,
    sh.show_time,
    sh.end_time,
    m.duration_minutes,
    sh.base_price,
    sc.total_seats
ORDER BY 
    sc.screen_name,
    sh.show_time;


-- ====================================================================
-- Alternative Query with Genre Information
-- ====================================================================

SELECT 
    t.theatre_name AS 'Theatre',
    t.address AS 'Address',
    sh.show_date AS 'Date',
    sc.screen_name AS 'Screen',
    m.movie_name AS 'Movie',
    GROUP_CONCAT(DISTINCT g.genre_name ORDER BY g.genre_name SEPARATOR ', ') AS 'Genres',
    l.language_name AS 'Language',
    m.rating AS 'Rating',
    m.dimension AS 'Format',
    sh.show_time AS 'Show Time',
    sh.end_time AS 'End Time',
    sh.base_price AS 'Base Price (₹)',
    CONCAT(
        FLOOR(m.duration_minutes / 60), 'h ',
        m.duration_minutes % 60, 'm'
    ) AS 'Duration'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Language l ON sh.language_id = l.language_id
    LEFT JOIN Movie_Genre mg ON m.movie_id = mg.movie_id
    LEFT JOIN Genre g ON mg.genre_id = g.genre_id
WHERE 
    t.theatre_name = 'PVR: Nexus Forum Mall'
    AND sh.show_date = '2026-04-25'
GROUP BY 
    sh.show_id,
    t.theatre_name,
    t.address,
    sh.show_date,
    sc.screen_name,
    m.movie_name,
    l.language_name,
    m.rating,
    m.dimension,
    sh.show_time,
    sh.end_time,
    sh.base_price,
    m.duration_minutes
ORDER BY 
    sc.screen_name,
    sh.show_time;


-- ====================================================================
-- Parameterized Query (Using Variables)
-- This makes it easy to change theatre and date
-- ====================================================================

SET @theatre_name = 'PVR: Nexus Forum Mall';
SET @show_date = '2026-04-25';

SELECT 
    t.theatre_name AS 'Theatre Name',
    c.city_name AS 'City',
    sh.show_date AS 'Show Date',
    sc.screen_name AS 'Screen',
    m.movie_name AS 'Movie Title',
    l.language_name AS 'Language',
    m.rating AS 'Certificate',
    m.dimension AS 'Format',
    TIME_FORMAT(sh.show_time, '%h:%i %p') AS 'Show Time',
    TIME_FORMAT(sh.end_time, '%h:%i %p') AS 'End Time',
    CONCAT('₹', sh.base_price) AS 'Starting Price'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN City c ON t.city_id = c.city_id
    INNER JOIN Language l ON sh.language_id = l.language_id
WHERE 
    t.theatre_name = @theatre_name
    AND sh.show_date = @show_date
ORDER BY 
    sc.screen_name,
    sh.show_time;


-- ====================================================================
-- Query with Available Seats Count
-- ====================================================================

SELECT 
    t.theatre_name AS 'Theatre',
    sh.show_date AS 'Date',
    sc.screen_name AS 'Screen',
    m.movie_name AS 'Movie',
    l.language_name AS 'Language',
    m.rating AS 'Rating',
    m.dimension AS 'Format',
    TIME_FORMAT(sh.show_time, '%h:%i %p') AS 'Show Time',
    TIME_FORMAT(sh.end_time, '%h:%i %p') AS 'End Time',
    sh.base_price AS 'Base Price (₹)',
    sc.total_seats AS 'Total Seats',
    COALESCE(booked_seats.seats_booked, 0) AS 'Booked Seats',
    (sc.total_seats - COALESCE(booked_seats.seats_booked, 0)) AS 'Available Seats'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Language l ON sh.language_id = l.language_id
    LEFT JOIN (
        SELECT 
            b.show_id,
            COUNT(bs.seat_id) AS seats_booked
        FROM 
            Booking b
            INNER JOIN Booking_Seat bs ON b.booking_id = bs.booking_id
        WHERE 
            b.booking_status = 'CONFIRMED'
        GROUP BY 
            b.show_id
    ) AS booked_seats ON sh.show_id = booked_seats.show_id
WHERE 
    t.theatre_name = 'PVR: Nexus Forum Mall'
    AND sh.show_date = '2026-04-25'
ORDER BY 
    sc.screen_name,
    sh.show_time;


-- ====================================================================
-- Query by Theatre ID (More efficient if you have theatre_id)
-- ====================================================================

SELECT 
    t.theatre_name,
    sh.show_date,
    sc.screen_name,
    m.movie_name,
    l.language_name,
    sh.show_time,
    sh.end_time,
    sh.base_price
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Language l ON sh.language_id = l.language_id
WHERE 
    t.theatre_id = 1  -- PVR: Nexus Forum Mall
    AND sh.show_date = '2026-04-25'
ORDER BY 
    sc.screen_name,
    sh.show_time;


-- ====================================================================
-- Expected Output Example (from the sample data)
-- ====================================================================
/*
+---------------------------+------------+----------+-------------------------------+----------+--------+--------+------------+----------+----------+
| Theatre                   | Date       | Screen   | Movie                         | Language | Rating | Format | Show Time  | End Time | Price(₹) |
+---------------------------+------------+----------+-------------------------------+----------+--------+--------+------------+----------+----------+
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Dasara                        | Telugu   | UA     | 2D     | 12:15:00   | 14:45:00 | 250.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Kisi Ka Bhai Kisi Ki Jaan     | Hindi    | UA     | 2D     | 01:00:00   | 03:25:00 | 300.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Kisi Ka Bhai Kisi Ki Jaan     | Hindi    | UA     | 2D     | 04:10:00   | 06:35:00 | 350.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Kisi Ka Bhai Kisi Ki Jaan     | Hindi    | UA     | 2D     | 06:20:00   | 08:45:00 | 400.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Kisi Ka Bhai Kisi Ki Jaan     | Hindi    | UA     | 2D     | 07:20:00   | 09:45:00 | 400.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Kisi Ka Bhai Kisi Ki Jaan     | Hindi    | UA     | 2D     | 10:30:00   | 12:55:00 | 350.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Tu Jhoothi Main Makkaar       | Hindi    | UA     | 2D     | 01:15:00   | 03:54:00 | 280.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 1 | Avatar: The Way of Water      | English  | UA     | 3D     | 01:20:00   | 04:32:00 | 500.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 2 | Pathaan                       | Hindi    | UA     | 2D     | 10:00:00   | 12:26:00 | 320.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 2 | Pathaan                       | Hindi    | UA     | 2D     | 01:30:00   | 03:56:00 | 350.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 2 | Pathaan                       | Hindi    | UA     | 2D     | 04:30:00   | 06:56:00 | 380.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 2 | Pathaan                       | Hindi    | UA     | 2D     | 07:30:00   | 09:56:00 | 400.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 3 | Varisu                        | Tamil    | UA     | 2D     | 11:00:00   | 13:49:00 | 270.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 3 | Varisu                        | Tamil    | UA     | 2D     | 02:30:00   | 05:19:00 | 300.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 3 | Varisu                        | Tamil    | UA     | 2D     | 06:00:00   | 08:49:00 | 350.00   |
| PVR: Nexus Forum Mall     | 2026-04-25 | Screen 3 | Ant-Man and the Wasp          | English  | UA     | 3D     | 09:30:00   | 11:35:00 | 450.00   |
+---------------------------+------------+----------+-------------------------------+----------+--------+--------+------------+----------+----------+
*/
