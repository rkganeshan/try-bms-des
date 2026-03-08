-- ====================================================================
-- Additional Useful Queries for BookMyShow System
-- ====================================================================

USE bookmyshow;

-- ====================================================================
-- Query 1: Find all theatres showing a specific movie on a given date
-- ====================================================================

SELECT 
    c.city_name AS 'City',
    t.theatre_name AS 'Theatre',
    t.address AS 'Address',
    sc.screen_name AS 'Screen',
    l.language_name AS 'Language',
    sh.show_time AS 'Show Time',
    sh.base_price AS 'Price (₹)'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN City c ON t.city_id = c.city_id
    INNER JOIN Language l ON sh.language_id = l.language_id
WHERE 
    m.movie_name = 'Kisi Ka Bhai Kisi Ki Jaan'
    AND sh.show_date = '2026-04-25'
ORDER BY 
    c.city_name,
    t.theatre_name,
    sh.show_time;


-- ====================================================================
-- Query 2: Get all movies playing in a city on a specific date
-- ====================================================================

SELECT DISTINCT
    m.movie_name AS 'Movie',
    GROUP_CONCAT(DISTINCT l.language_name ORDER BY l.language_name SEPARATOR ', ') AS 'Languages',
    m.duration_minutes AS 'Duration (min)',
    m.rating AS 'Rating',
    m.dimension AS 'Format',
    COUNT(DISTINCT sh.show_id) AS 'Total Shows',
    MIN(sh.base_price) AS 'Min Price (₹)',
    MAX(sh.base_price) AS 'Max Price (₹)'
FROM 
    Movie m
    INNER JOIN `Show` sh ON m.movie_id = sh.movie_id
    INNER JOIN Language l ON sh.language_id = l.language_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN City c ON t.city_id = c.city_id
WHERE 
    c.city_name = 'Bangalore'
    AND sh.show_date = '2026-04-25'
GROUP BY 
    m.movie_id,
    m.movie_name,
    m.duration_minutes,
    m.rating,
    m.dimension
ORDER BY 
    COUNT(DISTINCT sh.show_id) DESC;


-- ====================================================================
-- Query 3: Check seat availability for a specific show
-- ====================================================================

SELECT 
    m.movie_name AS 'Movie',
    t.theatre_name AS 'Theatre',
    sc.screen_name AS 'Screen',
    sh.show_date AS 'Date',
    sh.show_time AS 'Show Time',
    s.seat_type AS 'Seat Type',
    COUNT(*) AS 'Total Seats',
    COUNT(*) - COALESCE(SUM(CASE WHEN bs.seat_id IS NOT NULL THEN 1 ELSE 0 END), 0) AS 'Available',
    sh.base_price * s.price_multiplier AS 'Price (₹)'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Seat s ON sc.screen_id = s.screen_id
    LEFT JOIN Booking_Seat bs ON s.seat_id = bs.seat_id
    LEFT JOIN Booking b ON bs.booking_id = b.booking_id 
        AND b.show_id = sh.show_id 
        AND b.booking_status = 'CONFIRMED'
WHERE 
    sh.show_id = 1  -- Dasara show at 12:15 PM
GROUP BY 
    m.movie_name,
    t.theatre_name,
    sc.screen_name,
    sh.show_date,
    sh.show_time,
    s.seat_type,
    sh.base_price,
    s.price_multiplier
ORDER BY 
    s.seat_type;


-- ====================================================================
-- Query 4: Get user booking history
-- ====================================================================

SELECT 
    u.full_name AS 'User',
    m.movie_name AS 'Movie',
    t.theatre_name AS 'Theatre',
    sc.screen_name AS 'Screen',
    sh.show_date AS 'Show Date',
    sh.show_time AS 'Show Time',
    GROUP_CONCAT(CONCAT(s.seat_row, s.seat_number) ORDER BY s.seat_row, s.seat_number SEPARATOR ', ') AS 'Seats',
    b.total_amount AS 'Amount Paid (₹)',
    b.booking_status AS 'Status',
    b.booking_time AS 'Booked On'
FROM 
    Booking b
    INNER JOIN User u ON b.user_id = u.user_id
    INNER JOIN `Show` sh ON b.show_id = sh.show_id
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Booking_Seat bs ON b.booking_id = bs.booking_id
    INNER JOIN Seat s ON bs.seat_id = s.seat_id
WHERE 
    u.email = 'rajesh.kumar@example.com'
GROUP BY 
    u.full_name,
    m.movie_name,
    t.theatre_name,
    sc.screen_name,
    sh.show_date,
    sh.show_time,
    b.total_amount,
    b.booking_status,
    b.booking_time
ORDER BY 
    b.booking_time DESC;


-- ====================================================================
-- Query 5: Revenue report by theatre for a date range
-- ====================================================================

SELECT 
    t.theatre_name AS 'Theatre',
    COUNT(DISTINCT b.booking_id) AS 'Total Bookings',
    COUNT(bs.seat_id) AS 'Tickets Sold',
    SUM(b.total_amount) AS 'Total Revenue (₹)',
    AVG(b.total_amount) AS 'Avg Booking Value (₹)'
FROM 
    Theatre t
    INNER JOIN Screen sc ON t.theatre_id = sc.theatre_id
    INNER JOIN `Show` sh ON sc.screen_id = sh.screen_id
    INNER JOIN Booking b ON sh.show_id = b.show_id
    INNER JOIN Booking_Seat bs ON b.booking_id = bs.booking_id
WHERE 
    sh.show_date BETWEEN '2026-04-25' AND '2026-04-26'
    AND b.booking_status = 'CONFIRMED'
    AND b.payment_status = 'COMPLETED'
GROUP BY 
    t.theatre_id,
    t.theatre_name
ORDER BY 
    SUM(b.total_amount) DESC;


-- ====================================================================
-- Query 6: Most popular movies by booking count
-- ====================================================================

SELECT 
    m.movie_name AS 'Movie',
    COUNT(DISTINCT b.booking_id) AS 'Total Bookings',
    COUNT(bs.seat_id) AS 'Tickets Sold',
    SUM(b.total_amount) AS 'Revenue (₹)',
    COUNT(DISTINCT sh.show_id) AS 'Total Shows',
    ROUND(COUNT(bs.seat_id) * 100.0 / COUNT(DISTINCT sh.show_id), 2) AS 'Avg Tickets/Show'
FROM 
    Movie m
    INNER JOIN `Show` sh ON m.movie_id = sh.movie_id
    LEFT JOIN Booking b ON sh.show_id = b.show_id 
        AND b.booking_status = 'CONFIRMED'
    LEFT JOIN Booking_Seat bs ON b.booking_id = bs.booking_id
WHERE 
    sh.show_date >= '2026-04-25'
GROUP BY 
    m.movie_id,
    m.movie_name
ORDER BY 
    COUNT(DISTINCT b.booking_id) DESC;


-- ====================================================================
-- Query 7: Show occupancy rate
-- ====================================================================

SELECT 
    t.theatre_name AS 'Theatre',
    sc.screen_name AS 'Screen',
    m.movie_name AS 'Movie',
    sh.show_date AS 'Date',
    sh.show_time AS 'Show Time',
    sc.total_seats AS 'Total Seats',
    COUNT(bs.seat_id) AS 'Booked Seats',
    ROUND(COUNT(bs.seat_id) * 100.0 / sc.total_seats, 2) AS 'Occupancy %',
    CASE 
        WHEN COUNT(bs.seat_id) * 100.0 / sc.total_seats >= 90 THEN 'Housefull'
        WHEN COUNT(bs.seat_id) * 100.0 / sc.total_seats >= 70 THEN 'Filling Fast'
        WHEN COUNT(bs.seat_id) * 100.0 / sc.total_seats >= 40 THEN 'Available'
        ELSE 'Almost Empty'
    END AS 'Status'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    LEFT JOIN Booking b ON sh.show_id = b.show_id 
        AND b.booking_status = 'CONFIRMED'
    LEFT JOIN Booking_Seat bs ON b.booking_id = bs.booking_id
WHERE 
    sh.show_date = '2026-04-25'
GROUP BY 
    t.theatre_name,
    sc.screen_name,
    m.movie_name,
    sh.show_date,
    sh.show_time,
    sc.total_seats
ORDER BY 
    ROUND(COUNT(bs.seat_id) * 100.0 / sc.total_seats, 2) DESC;


-- ====================================================================
-- Query 8: Available seats for a show (detailed seat map)
-- ====================================================================

SELECT 
    s.seat_row AS 'Row',
    s.seat_number AS 'Number',
    s.seat_type AS 'Type',
    ROUND(sh.base_price * s.price_multiplier, 2) AS 'Price (₹)',
    CASE 
        WHEN bs.seat_id IS NOT NULL THEN 'Booked'
        ELSE 'Available'
    END AS 'Status'
FROM 
    Seat s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    CROSS JOIN `Show` sh
    LEFT JOIN Booking_Seat bs ON s.seat_id = bs.seat_id
    LEFT JOIN Booking b ON bs.booking_id = b.booking_id 
        AND b.show_id = sh.show_id 
        AND b.booking_status = 'CONFIRMED'
WHERE 
    sh.show_id = 1  -- Dasara show
    AND s.screen_id = sh.screen_id
ORDER BY 
    s.seat_row,
    s.seat_number;


-- ====================================================================
-- Query 9: Shows with no bookings (Performance issue identification)
-- ====================================================================

SELECT 
    t.theatre_name AS 'Theatre',
    m.movie_name AS 'Movie',
    sh.show_date AS 'Date',
    sh.show_time AS 'Show Time',
    l.language_name AS 'Language',
    sh.base_price AS 'Price (₹)'
FROM 
    `Show` sh
    INNER JOIN Movie m ON sh.movie_id = m.movie_id
    INNER JOIN Screen sc ON sh.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Language l ON sh.language_id = l.language_id
    LEFT JOIN Booking b ON sh.show_id = b.show_id 
        AND b.booking_status = 'CONFIRMED'
WHERE 
    b.booking_id IS NULL
    AND sh.show_date >= CURDATE()
ORDER BY 
    sh.show_date,
    sh.show_time;


-- ====================================================================
-- Query 10: Peak hours analysis
-- ====================================================================

SELECT 
    CASE 
        WHEN HOUR(sh.show_time) BETWEEN 6 AND 11 THEN 'Morning (6AM-12PM)'
        WHEN HOUR(sh.show_time) BETWEEN 12 AND 17 THEN 'Afternoon (12PM-6PM)'
        WHEN HOUR(sh.show_time) BETWEEN 18 AND 23 THEN 'Evening (6PM-12AM)'
        ELSE 'Night (12AM-6AM)'
    END AS 'Time Slot',
    COUNT(DISTINCT sh.show_id) AS 'Total Shows',
    COUNT(DISTINCT b.booking_id) AS 'Total Bookings',
    COUNT(bs.seat_id) AS 'Tickets Sold',
    SUM(b.total_amount) AS 'Revenue (₹)',
    ROUND(AVG(b.total_amount), 2) AS 'Avg Booking (₹)'
FROM 
    `Show` sh
    LEFT JOIN Booking b ON sh.show_id = b.show_id 
        AND b.booking_status = 'CONFIRMED'
    LEFT JOIN Booking_Seat bs ON b.booking_id = bs.booking_id
GROUP BY 
    CASE 
        WHEN HOUR(sh.show_time) BETWEEN 6 AND 11 THEN 'Morning (6AM-12PM)'
        WHEN HOUR(sh.show_time) BETWEEN 12 AND 17 THEN 'Afternoon (12PM-6PM)'
        WHEN HOUR(sh.show_time) BETWEEN 18 AND 23 THEN 'Evening (6PM-12AM)'
        ELSE 'Night (12AM-6AM)'
    END
ORDER BY 
    SUM(b.total_amount) DESC;
