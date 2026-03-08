-- ====================================================================
-- BookMyShow Database - Sample Data Insertion
-- MySQL Data Population Script
-- ====================================================================

USE bookmyshow;

-- ====================================================================
-- Insert Cities
-- ====================================================================
INSERT INTO City (city_name, state) VALUES
('Mumbai', 'Maharashtra'),
('Delhi', 'Delhi'),
('Bangalore', 'Karnataka'),
('Hyderabad', 'Telangana'),
('Chennai', 'Tamil Nadu'),
('Pune', 'Maharashtra'),
('Kolkata', 'West Bengal');

-- ====================================================================
-- Insert Theatres
-- ====================================================================
INSERT INTO Theatre (theatre_name, address, city_id, pincode) VALUES
('PVR: Nexus Forum Mall', 'Koramangala, Hosur Main Road', 3, '560095'),
('INOX: Phoenix Marketcity', 'Kurla West, LBS Marg', 1, '400070'),
('Cinepolis: Seasons Mall', 'Magarpatta, Hadapsar', 6, '411028'),
('PVR: Promenade Mall', 'Kothaguda, Kondapur', 4, '500084'),
('INOX: Forum Mall', 'Koramangala 7th Block', 3, '560095'),
('PVR: Select City Walk', 'Saket District Centre', 2, '110017'),
('Cinepolis: Mantri Square', 'Malleswaram, Sampige Road', 3, '560003');

-- ====================================================================
-- Insert Screens
-- ====================================================================
INSERT INTO Screen (theatre_id, screen_name, total_seats) VALUES
-- PVR: Nexus Forum Mall (theatre_id = 1)
(1, 'Screen 1', 200),
(1, 'Screen 2', 150),
(1, 'Screen 3', 180),
-- INOX: Phoenix Marketcity (theatre_id = 2)
(2, 'Screen 1', 220),
(2, 'Screen 2', 160),
-- Cinepolis: Seasons Mall (theatre_id = 3)
(3, 'Screen 1', 190),
(3, 'Screen 2', 170),
-- PVR: Promenade Mall (theatre_id = 4)
(4, 'Screen 1', 210),
(4, 'Screen 2', 140),
-- INOX: Forum Mall (theatre_id = 5)
(5, 'Screen 1', 195),
(5, 'Screen 2', 165);

-- ====================================================================
-- Insert Languages
-- ====================================================================
INSERT INTO Language (language_name) VALUES
('Telugu'),
('Hindi'),
('English'),
('Tamil'),
('Kannada'),
('Malayalam'),
('Bengali'),
('Marathi');

-- ====================================================================
-- Insert Genres
-- ====================================================================
INSERT INTO Genre (genre_name) VALUES
('Action'),
('Drama'),
('Comedy'),
('Romance'),
('Thriller'),
('Sci-Fi'),
('Horror'),
('Adventure'),
('Fantasy'),
('Animation');

-- ====================================================================
-- Insert Movies
-- ====================================================================
INSERT INTO Movie (movie_name, duration_minutes, release_date, rating, dimension, description) VALUES
('Dasara', 150, '2023-03-30', 'UA', '2D', 'A period action drama set in Singareni coal mines'),
('Kisi Ka Bhai Kisi Ki Jaan', 145, '2023-04-21', 'UA', '2D', 'An action-packed family entertainer'),
('Tu Jhoothi Main Makkaar', 159, '2023-03-08', 'UA', '2D', 'A romantic comedy about modern relationships'),
('Avatar: The Way of Water', 192, '2022-12-16', 'UA', '3D', 'Jake Sully lives with his family on Pandora'),
('Pathaan', 146, '2023-01-25', 'UA', '2D', 'An action thriller spy film'),
('Varisu', 169, '2023-01-11', 'UA', '2D', 'A family drama with action elements'),
('Ant-Man and the Wasp: Quantumania', 125, '2023-02-17', 'UA', '3D', 'Scott Lang and Hope van Dyne explore the Quantum Realm');

-- ====================================================================
-- Map Movies to Languages
-- ====================================================================
INSERT INTO Movie_Language (movie_id, language_id) VALUES
-- Dasara: Telugu
(1, 1),
-- Kisi Ka Bhai Kisi Ki Jaan: Hindi
(2, 2),
-- Tu Jhoothi Main Makkaar: Hindi
(3, 2),
-- Avatar: English, Hindi, Telugu, Tamil
(4, 3),
(4, 2),
(4, 1),
(4, 4),
-- Pathaan: Hindi, English
(5, 2),
(5, 3),
-- Varisu: Tamil, Telugu, Hindi
(6, 4),
(6, 1),
(6, 2),
-- Ant-Man: English, Hindi
(7, 3),
(7, 2);

-- ====================================================================
-- Map Movies to Genres
-- ====================================================================
INSERT INTO Movie_Genre (movie_id, genre_id) VALUES
-- Dasara: Action, Drama
(1, 1),
(1, 2),
-- Kisi Ka Bhai Kisi Ki Jaan: Action, Comedy
(2, 1),
(2, 3),
-- Tu Jhoothi Main Makkaar: Romance, Comedy
(3, 4),
(3, 3),
-- Avatar: Sci-Fi, Adventure, Fantasy
(4, 6),
(4, 8),
(4, 9),
-- Pathaan: Action, Thriller
(5, 1),
(5, 5),
-- Varisu: Drama, Action
(6, 2),
(6, 1),
-- Ant-Man: Action, Sci-Fi, Adventure
(7, 1),
(7, 6),
(7, 8);

-- ====================================================================
-- Insert Shows (Based on the image: Theatre 1, Screen 1, Date: 2026-04-25)
-- ====================================================================
INSERT INTO `Show` (movie_id, screen_id, language_id, show_date, show_time, end_time, base_price) VALUES
-- Screen 1, Theatre 1 (PVR: Nexus Forum Mall) - April 25, 2026
-- Dasara (Telugu, 2D)
(1, 1, 1, '2026-04-25', '12:15:00', '14:45:00', 250.00),

-- Kisi Ka Bhai Kisi Ki Jaan (Hindi, 2D) - Multiple shows
(2, 1, 2, '2026-04-25', '01:00:00', '03:25:00', 300.00),
(2, 1, 2, '2026-04-25', '04:10:00', '06:35:00', 350.00),
(2, 1, 2, '2026-04-25', '06:20:00', '08:45:00', 400.00),
(2, 1, 2, '2026-04-25', '07:20:00', '09:45:00', 400.00),
(2, 1, 2, '2026-04-25', '10:30:00', '12:55:00', 350.00),

-- Tu Jhoothi Main Makkaar (Hindi, 2D)
(3, 1, 2, '2026-04-25', '01:15:00', '03:54:00', 280.00),

-- Avatar: The Way of Water (English, 3D)
(4, 1, 3, '2026-04-25', '01:20:00', '04:32:00', 500.00),

-- Additional shows on other screens for variety
-- Screen 2, Theatre 1 - April 25, 2026
(5, 2, 2, '2026-04-25', '10:00:00', '12:26:00', 320.00),
(5, 2, 2, '2026-04-25', '01:30:00', '03:56:00', 350.00),
(5, 2, 2, '2026-04-25', '04:30:00', '06:56:00', 380.00),
(5, 2, 2, '2026-04-25', '07:30:00', '09:56:00', 400.00),

-- Screen 3, Theatre 1 - April 25, 2026
(6, 3, 4, '2026-04-25', '11:00:00', '13:49:00', 270.00),
(6, 3, 4, '2026-04-25', '02:30:00', '05:19:00', 300.00),
(6, 3, 4, '2026-04-25', '06:00:00', '08:49:00', 350.00),

(7, 3, 3, '2026-04-25', '09:30:00', '11:35:00', 450.00),

-- Shows on April 26, 2026 (Next day)
(1, 1, 1, '2026-04-26', '11:00:00', '13:30:00', 250.00),
(2, 1, 2, '2026-04-26', '02:00:00', '04:25:00', 300.00),
(3, 1, 2, '2026-04-26', '05:00:00', '07:39:00', 280.00),
(4, 1, 3, '2026-04-26', '08:00:00', '11:12:00', 500.00),

-- Shows on other theatres - April 25, 2026
-- Theatre 2 (INOX: Phoenix Marketcity), Screen 1
(2, 4, 2, '2026-04-25', '11:30:00', '13:55:00', 310.00),
(2, 4, 2, '2026-04-25', '02:30:00', '04:55:00', 340.00),
(2, 4, 2, '2026-04-25', '05:30:00', '07:55:00', 390.00),

(4, 4, 2, '2026-04-25', '08:30:00', '11:42:00', 480.00);

-- ====================================================================
-- Insert Seats (Sample seats for Screen 1, Theatre 1)
-- ====================================================================
-- Rows A-E: Normal seats (price_multiplier = 1.0)
-- Rows F-H: Premium seats (price_multiplier = 1.3)
-- Rows I-J: Recliner seats (price_multiplier = 1.8)

-- Row A (Normal - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'A', n, 'NORMAL', 1.00
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row B (Normal - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'B', n, 'NORMAL', 1.00
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row C (Normal - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'C', n, 'NORMAL', 1.00
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row D (Normal - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'D', n, 'NORMAL', 1.00
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row E (Normal - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'E', n, 'NORMAL', 1.00
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row F (Premium - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'F', n, 'PREMIUM', 1.30
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row G (Premium - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'G', n, 'PREMIUM', 1.30
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row H (Premium - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'H', n, 'PREMIUM', 1.30
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row I (Recliner - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'I', n, 'RECLINER', 1.80
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- Row J (Recliner - 20 seats)
INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type, price_multiplier)
SELECT 1, 'J', n, 'RECLINER', 1.80
FROM (SELECT 1 AS n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
      UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS nums;

-- ====================================================================
-- Insert Users
-- ====================================================================
INSERT INTO User (full_name, email, phone) VALUES
('Rajesh Kumar', 'rajesh.kumar@example.com', '+919876543210'),
('Priya Sharma', 'priya.sharma@example.com', '+919876543211'),
('Amit Patel', 'amit.patel@example.com', '+919876543212'),
('Sneha Reddy', 'sneha.reddy@example.com', '+919876543213'),
('Vikram Singh', 'vikram.singh@example.com', '+919876543214'),
('Ananya Iyer', 'ananya.iyer@example.com', '+919876543215');

-- ====================================================================
-- Insert Bookings
-- ====================================================================
INSERT INTO Booking (user_id, show_id, total_amount, booking_status, payment_status) VALUES
(1, 1, 500.00, 'CONFIRMED', 'COMPLETED'),  -- Rajesh booked Dasara
(2, 2, 600.00, 'CONFIRMED', 'COMPLETED'),  -- Priya booked Kisi Ka Bhai
(3, 4, 900.00, 'CONFIRMED', 'COMPLETED'),  -- Amit booked Avatar 3D
(4, 9, 640.00, 'CONFIRMED', 'COMPLETED'),  -- Sneha booked Pathaan
(5, 3, 700.00, 'CONFIRMED', 'COMPLETED'),  -- Vikram booked Kisi Ka Bhai
(6, 8, 500.00, 'CANCELLED', 'COMPLETED'); -- Ananya cancelled

-- ====================================================================
-- Insert Booking_Seat (Seat assignments for bookings)
-- ====================================================================
-- Booking 1: Rajesh - 2 Normal seats (Row A)
INSERT INTO Booking_Seat (booking_id, seat_id, price) VALUES
(1, 5, 250.00),   -- Seat A5
(1, 6, 250.00);   -- Seat A6

-- Booking 2: Priya - 2 Normal seats (Row B)
INSERT INTO Booking_Seat (booking_id, seat_id, price) VALUES
(2, 25, 300.00),  -- Seat B5
(2, 26, 300.00);  -- Seat B6

-- Booking 3: Amit - 2 Recliner seats (Row I) for Avatar 3D
INSERT INTO Booking_Seat (booking_id, seat_id, price) VALUES
(3, 165, 900.00), -- Seat I5 (500 * 1.8 = 900, but divided across 2 seats)
(3, 166, 900.00); -- Seat I6

-- Booking 4: Sneha - 2 Premium seats (Row F)
INSERT INTO Booking_Seat (booking_id, seat_id, price) VALUES
(4, 105, 416.00), -- Seat F5 (320 * 1.3 = 416)
(4, 106, 416.00); -- Seat F6

-- Booking 5: Vikram - 2 Premium seats (Row G) for Kisi Ka Bhai
INSERT INTO Booking_Seat (booking_id, seat_id, price) VALUES
(5, 125, 455.00), -- Seat G5 (350 * 1.3 = 455)
(5, 126, 455.00); -- Seat G6

-- Booking 6: Ananya - 1 Normal seat (Cancelled)
INSERT INTO Booking_Seat (booking_id, seat_id, price) VALUES
(6, 45, 500.00);  -- Seat C5

-- ====================================================================
-- End of Sample Data Insertion
-- ====================================================================
