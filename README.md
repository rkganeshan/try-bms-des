# BookMyShow Database Design

## Overview

This project contains a complete database design for a movie ticket booking system similar to BookMyShow, including entity-relationship modeling, normalized table structures, and SQL queries.

### Requirements

**P1:** Design normalized database tables (1NF, 2NF, 3NF, BCNF) with all entities, attributes, and sample data.

**P2:** Write a query to list all shows on a given date at a given theatre with show timings.

---

## Database Design

### Entities (13 Tables)

The database includes the following normalized tables:

1. **City** - Cities where theatres are located
2. **Theatre** - Cinema halls/multiplexes
3. **Screen** - Individual screens within theatres
4. **Movie** - Movie information
5. **Language** - Movie languages
6. **Genre** - Movie genres
7. **Show** - Show timings and pricing
8. **Seat** - Seat details with types (Normal, Premium, Recliner)
9. **User** - Customer information
10. **Booking** - Booking records
11. **Movie_Language** - Movie-Language mapping (junction table)
12. **Movie_Genre** - Movie-Genre mapping (junction table)
13. **Booking_Seat** - Booking-Seat mapping (junction table)

### Normalization

All tables comply with:

- **1NF** - All attributes are atomic, no repeating groups
- **2NF** - No partial dependencies
- **3NF** - No transitive dependencies
- **BCNF** - Every determinant is a candidate key

Detailed normalization analysis is available in `documentation/DATABASE_DESIGN.md`.

---

## Project Structure

```
bms-des/
├── README.md                              # This file
├── setup.sh                               # Automated setup script
│
├── documentation/
│   ├── DATABASE_DESIGN.md                 # Detailed entity and normalization analysis
│   └── ER_DIAGRAM.md                      # Entity-Relationship diagram
│
├── schema/
│   ├── 01_create_tables.sql               # Table creation (DDL)
│   ├── 02_insert_sample_data.sql          # Sample data insertion (DML)
│   └── 03_test_queries.sql                # Verification queries
│
└── queries/
    ├── P2_list_shows_by_date_and_theatre.sql  # P2 solution
    └── additional_queries.sql             # Additional useful queries
```

---

## Setup Instructions

### Manual Setup

```bash
# Step 1: Create database and tables
mysql -u root -p < schema/01_create_tables.sql

# Step 2: Insert sample data
mysql -u root -p < schema/02_insert_sample_data.sql

# Step 3: Verify setup
mysql -u root -p < schema/03_test_queries.sql
```

---

## P2 Query Solution

Query to list all shows on a given date at a given theatre:

```sql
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
    t.theatre_name = 'PVR: Nexus Forum Mall'
    AND sh.show_date = '2026-04-25'
ORDER BY
    sc.screen_name,
    sh.show_time;
```

Run the complete solution:

```bash
mysql -u root -p < queries/P2_list_shows_by_date_and_theatre.sql
```

---

## Sample Data

The database includes sample data based on the provided screenshot:

- 7 cities (Mumbai, Delhi, Bangalore, etc.)
- 7 theatres (PVR, INOX, Cinepolis)
- 7 movies (Dasara, Kisi Ka Bhai Kisi Ki Jaan, Avatar, etc.)
- 25+ show timings across multiple dates
- 200 seats with different types and pricing
- Sample users and bookings

---

## Documentation

- **`documentation/DATABASE_DESIGN.md`** - Complete entity list, attributes, normalization proof, and design decisions
- **`documentation/ER_DIAGRAM.md`** - Entity-Relationship diagram with cardinality and relationships
- **`schema/01_create_tables.sql`** - SQL to create all tables
- **`schema/02_insert_sample_data.sql`** - SQL with sample data
- **`queries/P2_list_shows_by_date_and_theatre.sql`** - P2 solution with multiple variations

---

## Key Features

- Fully normalized database design (1NF, 2NF, 3NF, BCNF)
- 13 tables covering all business requirements
- Referential integrity with foreign keys
- Proper indexing for query performance
- Flexible pricing based on seat types
- Multi-language and multi-genre support for movies
- Real-world sample data from actual movie listings

---

## Requirements

- MySQL 5.7+
- All SQL queries are directly executable on MySQL
