# BookMyShow Database Design Documentation

## 1. Entity Identification

Based on the BookMyShow ticketing platform requirements, the following entities have been identified:

### Core Entities

1. **Theatre**
   - Represents a cinema hall/multiplex location
2. **Screen**
   - Individual screens within a theatre (a theatre can have multiple screens)
3. **Movie**
   - Movies available for booking
4. **Show**
   - A specific screening of a movie on a particular screen at a specific date and time
5. **Seat**
   - Individual seats in a screen
6. **Booking**
   - Customer ticket bookings
7. **Booking_Seat**
   - Maps seats to bookings (many-to-many relationship)
8. **User**
   - Customers who book tickets

9. **City**
   - Cities where theatres are located

10. **Language**
    - Languages in which movies are available

11. **Genre**
    - Movie genres

12. **Movie_Language**
    - Maps movies to languages (many-to-many)

13. **Movie_Genre**
    - Maps movies to genres (many-to-many)

---

## 2. Entity Attributes

### City

| Attribute | Type         | Constraint                  | Description       |
| --------- | ------------ | --------------------------- | ----------------- |
| city_id   | INT          | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| city_name | VARCHAR(100) | NOT NULL, UNIQUE            | City name         |
| state     | VARCHAR(100) | NOT NULL                    | State name        |

### Theatre

| Attribute    | Type         | Constraint                  | Description       |
| ------------ | ------------ | --------------------------- | ----------------- |
| theatre_id   | INT          | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| theatre_name | VARCHAR(200) | NOT NULL                    | Theatre name      |
| address      | VARCHAR(500) | NOT NULL                    | Complete address  |
| city_id      | INT          | FOREIGN KEY                 | Reference to City |
| pincode      | VARCHAR(10)  | NOT NULL                    | Postal code       |

### Screen

| Attribute   | Type        | Constraint                  | Description            |
| ----------- | ----------- | --------------------------- | ---------------------- |
| screen_id   | INT         | PRIMARY KEY, AUTO_INCREMENT | Unique identifier      |
| theatre_id  | INT         | FOREIGN KEY                 | Reference to Theatre   |
| screen_name | VARCHAR(50) | NOT NULL                    | Screen number/name     |
| total_seats | INT         | NOT NULL                    | Total seating capacity |

### Movie

| Attribute        | Type         | Constraint                  | Description       |
| ---------------- | ------------ | --------------------------- | ----------------- |
| movie_id         | INT          | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| movie_name       | VARCHAR(200) | NOT NULL                    | Movie title       |
| duration_minutes | INT          | NOT NULL                    | Movie duration    |
| release_date     | DATE         | NOT NULL                    | Release date      |
| rating           | ENUM         | NOT NULL                    | U, UA, A, etc.    |
| dimension        | ENUM         | NOT NULL                    | 2D, 3D, IMAX      |
| description      | TEXT         | NULL                        | Movie description |

### Language

| Attribute     | Type        | Constraint                  | Description       |
| ------------- | ----------- | --------------------------- | ----------------- |
| language_id   | INT         | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| language_name | VARCHAR(50) | NOT NULL, UNIQUE            | Language name     |

### Genre

| Attribute  | Type        | Constraint                  | Description       |
| ---------- | ----------- | --------------------------- | ----------------- |
| genre_id   | INT         | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| genre_name | VARCHAR(50) | NOT NULL, UNIQUE            | Genre name        |

### Movie_Language

| Attribute   | Type | Constraint               | Description           |
| ----------- | ---- | ------------------------ | --------------------- |
| movie_id    | INT  | FOREIGN KEY, PRIMARY KEY | Reference to Movie    |
| language_id | INT  | FOREIGN KEY, PRIMARY KEY | Reference to Language |

### Movie_Genre

| Attribute | Type | Constraint               | Description        |
| --------- | ---- | ------------------------ | ------------------ |
| movie_id  | INT  | FOREIGN KEY, PRIMARY KEY | Reference to Movie |
| genre_id  | INT  | FOREIGN KEY, PRIMARY KEY | Reference to Genre |

### Show

| Attribute   | Type          | Constraint                  | Description                  |
| ----------- | ------------- | --------------------------- | ---------------------------- |
| show_id     | INT           | PRIMARY KEY, AUTO_INCREMENT | Unique identifier            |
| movie_id    | INT           | FOREIGN KEY                 | Reference to Movie           |
| screen_id   | INT           | FOREIGN KEY                 | Reference to Screen          |
| language_id | INT           | FOREIGN KEY                 | Movie language for this show |
| show_date   | DATE          | NOT NULL                    | Date of show                 |
| show_time   | TIME          | NOT NULL                    | Start time                   |
| end_time    | TIME          | NOT NULL                    | End time (calculated)        |
| base_price  | DECIMAL(10,2) | NOT NULL                    | Ticket base price            |

### Seat

| Attribute        | Type         | Constraint                  | Description               |
| ---------------- | ------------ | --------------------------- | ------------------------- |
| seat_id          | INT          | PRIMARY KEY, AUTO_INCREMENT | Unique identifier         |
| screen_id        | INT          | FOREIGN KEY                 | Reference to Screen       |
| seat_row         | VARCHAR(5)   | NOT NULL                    | Row (A, B, C, etc.)       |
| seat_number      | INT          | NOT NULL                    | Seat number in row        |
| seat_type        | ENUM         | NOT NULL                    | NORMAL, PREMIUM, RECLINER |
| price_multiplier | DECIMAL(3,2) | NOT NULL                    | Multiplier for pricing    |

### User

| Attribute  | Type         | Constraint                  | Description           |
| ---------- | ------------ | --------------------------- | --------------------- |
| user_id    | INT          | PRIMARY KEY, AUTO_INCREMENT | Unique identifier     |
| full_name  | VARCHAR(200) | NOT NULL                    | User's full name      |
| email      | VARCHAR(100) | NOT NULL, UNIQUE            | Email address         |
| phone      | VARCHAR(15)  | NOT NULL                    | Phone number          |
| created_at | TIMESTAMP    | DEFAULT CURRENT_TIMESTAMP   | Account creation time |

### Booking

| Attribute      | Type          | Constraint                  | Description                |
| -------------- | ------------- | --------------------------- | -------------------------- |
| booking_id     | INT           | PRIMARY KEY, AUTO_INCREMENT | Unique identifier          |
| user_id        | INT           | FOREIGN KEY                 | Reference to User          |
| show_id        | INT           | FOREIGN KEY                 | Reference to Show          |
| booking_time   | TIMESTAMP     | DEFAULT CURRENT_TIMESTAMP   | Booking timestamp          |
| total_amount   | DECIMAL(10,2) | NOT NULL                    | Total booking amount       |
| booking_status | ENUM          | NOT NULL                    | CONFIRMED, CANCELLED       |
| payment_status | ENUM          | NOT NULL                    | PENDING, COMPLETED, FAILED |

### Booking_Seat

| Attribute       | Type          | Constraint                  | Description              |
| --------------- | ------------- | --------------------------- | ------------------------ |
| booking_seat_id | INT           | PRIMARY KEY, AUTO_INCREMENT | Unique identifier        |
| booking_id      | INT           | FOREIGN KEY                 | Reference to Booking     |
| seat_id         | INT           | FOREIGN KEY                 | Reference to Seat        |
| price           | DECIMAL(10,2) | NOT NULL                    | Price paid for this seat |

---

## 3. Normalization Analysis

### First Normal Form (1NF)

**Satisfied**

- All tables have atomic values (no repeating groups)
- Each column contains single values
- Each row is unique (primary keys defined)

### Second Normal Form (2NF)

**Satisfied**

- All tables are in 1NF
- No partial dependencies (all non-key attributes depend on the entire primary key)
- For composite keys (Movie_Language, Movie_Genre, Booking_Seat), all attributes depend on the complete key

### Third Normal Form (3NF)

**Satisfied**

- All tables are in 2NF
- No transitive dependencies
- Example: Theatre has city_id (FK) instead of storing city_name directly
- Movie_Language separates language from movie to avoid redundancy

### Boyce-Codd Normal Form (BCNF)

**Satisfied**

- All tables are in 3NF
- For every functional dependency X → Y, X is a superkey
- No overlapping candidate keys causing anomalies

---

## 4. Relationships

1. **City (1) → (N) Theatre**: One city has many theatres
2. **Theatre (1) → (N) Screen**: One theatre has many screens
3. **Screen (1) → (N) Seat**: One screen has many seats
4. **Screen (1) → (N) Show**: One screen hosts many shows
5. **Movie (1) → (N) Show**: One movie has many shows
6. **Language (1) → (N) Show**: One language can have many shows
7. **Movie (M) ← → (N) Language**: Many-to-many via Movie_Language
8. **Movie (M) ← → (N) Genre**: Many-to-many via Movie_Genre
9. **User (1) → (N) Booking**: One user makes many bookings
10. **Show (1) → (N) Booking**: One show has many bookings
11. **Booking (M) ← → (N) Seat**: Many-to-many via Booking_Seat

---

## 5. Sample Data Examples

### City

| city_id | city_name | state       |
| ------- | --------- | ----------- |
| 1       | Mumbai    | Maharashtra |
| 2       | Delhi     | Delhi       |
| 3       | Bangalore | Karnataka   |

### Theatre

| theatre_id | theatre_name             | address                | city_id | pincode |
| ---------- | ------------------------ | ---------------------- | ------- | ------- |
| 1          | PVR: Nexus Forum Mall    | Koramangala, Bangalore | 3       | 560095  |
| 2          | INOX: Phoenix Marketcity | Kurla, Mumbai          | 1       | 400070  |

### Movie

| movie_id | movie_name                | duration_minutes | release_date | rating | dimension |
| -------- | ------------------------- | ---------------- | ------------ | ------ | --------- |
| 1        | Dasara                    | 150              | 2023-03-30   | UA     | 2D        |
| 2        | Kisi Ka Bhai Kisi Ki Jaan | 145              | 2023-04-21   | UA     | 2D        |
| 3        | Avatar: The Way of Water  | 192              | 2022-12-16   | UA     | 3D        |

### Show (for Theatre 1, Screen 1, Date: 2026-04-25)

| show_id | movie_id | screen_id | language_id | show_date  | show_time | end_time |
| ------- | -------- | --------- | ----------- | ---------- | --------- | -------- |
| 1       | 1        | 1         | 1           | 2026-04-25 | 12:15:00  | 14:45:00 |
| 2       | 2        | 1         | 2           | 2026-04-25 | 01:00:00  | 03:25:00 |
| 3       | 2        | 1         | 2           | 2026-04-25 | 04:10:00  | 06:35:00 |
| 4       | 2        | 1         | 2           | 2026-04-25 | 06:20:00  | 08:45:00 |

---

## 6. Design Decisions

1. **Separate Screen Entity**: Theatres can have multiple screens, each showing different movies simultaneously
2. **Show Entity**: Captures specific screening instances with date, time, and pricing
3. **Language at Show Level**: Same movie can be shown in different languages
4. **Seat Entity**: Pre-defined seats for each screen with types and pricing
5. **Booking_Seat Junction**: Allows multiple seats per booking
6. **City Normalization**: Separates city information to avoid redundancy
7. **Movie-Language-Genre Separation**: Supports multilingual movies and multiple genres

This design supports:

- Multiple theatres in multiple cities
- Multiple screens per theatre
- Multiple shows per day per screen
- Flexible pricing based on seat type
- Multi-seat bookings
- Show scheduling with date and time
- Multilingual movie support
