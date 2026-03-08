# BookMyShow Entity-Relationship Diagram

## Visual Representation (Text-Based)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                         BookMyShow Database ER Diagram                        │
└──────────────────────────────────────────────────────────────────────────────┘

┌──────────┐
│   City   │
│──────────│
│ city_id  │◄─────────┐
│city_name │          │
│  state   │          │ 1
└──────────┘          │
                      │
                      │ N
                ┌─────┴──────┐
                │  Theatre   │
                │────────────│
                │theatre_id  │◄─────────┐
                │theatre_name│          │
                │  address   │          │ 1
                │  city_id   │          │
                │  pincode   │          │
                └────────────┘          │
                                        │
                                        │ N
                                  ┌─────┴────┐
                                  │  Screen  │
                                  │──────────│
                                  │screen_id │◄───────────┐
                                  │theatre_id│            │
                                  │screen_name            │ 1
                                  │total_seats│           │
                                  └──────────┘            │
                                       │                  │
                           ┌───────────┼──────────────┐   │
                           │ 1         │ 1            │   │
                           │           │              │   │ N
                           │ N         │ N            │ N │
                      ┌────┴───┐  ┌────┴────┐    ┌────┴───────┐
                      │  Seat  │  │  Show   │    │            │
                      │────────│  │─────────│    │            │
                      │seat_id │  │show_id  │    │            │
                      │screen_id  │movie_id │◄───┼────────┐   │
                      │seat_row│  │screen_id│    │        │   │
                      │seat_num│  │language_│    │        │   │
                      │seat_type  │show_date│    │        │   │
                      │price_  │  │show_time│    │        │   │
                      │mult.   │  │end_time │    │        │   │
                      └────┬───┘  │base_price    │        │   │
                           │      └────┬────┘    │        │   │
                           │           │         │        │   │
                           │           │ 1       │        │   │
                           │           │         │        │   │
                           │           │ N       │        │ 1 │
                           │      ┌────┴────┐    │        │   │
                           │      │ Booking │    │        │   │
                           │      │─────────│    │   ┌────┴────────┐
                           │      │booking_ │    │   │    Movie    │
                           │      │   id    │    │   │─────────────│
                           │      │user_id  │◄───┼───│  movie_id   │
                           │      │show_id  │    │   │ movie_name  │
                           │      │booking_ │    │   │  duration   │
                           │      │  time   │    │   │release_date │
                           │      │total_   │    │   │   rating    │
                           │      │ amount  │    │   │  dimension  │
                           │      │status   │    │   │ description │
                           │      └────┬────┘    │   └─────┬───────┘
                           │           │         │         │
                           │           │ 1       │         │
                           │           │         │         │ N
                           │           │ N       │         │
                           │      ┌────┴────┐    │    ┌────┴─────────┐
                           │      │Booking_ │    │    │Movie_Language│
                           │      │  Seat   │    │    │──────────────│
                           └──────┤─────────│    │    │  movie_id    │
                                N │booking_ │    │    │ language_id  │
                                  │  seat_id│    │    └──────┬───────┘
                                  │seat_id  │    │           │
                                  │  price  │    │           │ N
                                  └─────────┘    │           │
                                                 │           │ 1
┌────────────┐                                   │      ┌────┴─────┐
│    User    │                                   │      │ Language │
│────────────│                                   │      │──────────│
│  user_id   │───────────────────────────────────┘      │language_ │
│ full_name  │                                          │   id     │
│   email    │                                          │language_ │
│   phone    │                                          │  name    │
└────────────┘                                          └──────────┘


┌────────────┐
│   Genre    │
│────────────│
│  genre_id  │◄─────────┐
│ genre_name │          │
└────────────┘          │ 1
                        │
                        │ N
                   ┌────┴────────┐
                   │Movie_Genre  │
                   │─────────────│
                   │  movie_id   │
                   │  genre_id   │
                   └─────────────┘
```

## Relationship Types

### One-to-Many (1:N)
- **City** → **Theatre**: One city has many theatres
- **Theatre** → **Screen**: One theatre has many screens  
- **Screen** → **Seat**: One screen has many seats
- **Screen** → **Show**: One screen has many shows
- **Movie** → **Show**: One movie has many shows
- **Language** → **Show**: One language has many shows
- **User** → **Booking**: One user makes many bookings
- **Show** → **Booking**: One show has many bookings

### Many-to-Many (M:N)
- **Movie** ↔ **Language**: Via `Movie_Language` junction table
- **Movie** ↔ **Genre**: Via `Movie_Genre` junction table
- **Booking** ↔ **Seat**: Via `Booking_Seat` junction table

## Cardinality Summary

```
City (1) ───< Theatre (N)
Theatre (1) ───< Screen (N)
Screen (1) ───< Seat (N)
Screen (1) ───< Show (N)
Movie (1) ───< Show (N)
Language (1) ───< Show (N)
User (1) ───< Booking (N)
Show (1) ───< Booking (N)

Movie (M) ───< Movie_Language >─── (N) Language
Movie (M) ───< Movie_Genre >─── (N) Genre
Booking (M) ───< Booking_Seat >─── (N) Seat
```

## Key Attributes (Primary Keys)

| Entity | Primary Key | Auto Increment |
|--------|-------------|----------------|
| City | city_id | ✓ |
| Theatre | theatre_id | ✓ |
| Screen | screen_id | ✓ |
| Movie | movie_id | ✓ |
| Language | language_id | ✓ |
| Genre | genre_id | ✓ |
| Show | show_id | ✓ |
| Seat | seat_id | ✓ |
| User | user_id | ✓ |
| Booking | booking_id | ✓ |
| Booking_Seat | booking_seat_id | ✓ |
| Movie_Language | (movie_id, language_id) | ✗ |
| Movie_Genre | (movie_id, genre_id) | ✗ |

## Foreign Key Relationships

```
Theatre.city_id          → City.city_id
Screen.theatre_id        → Theatre.theatre_id
Seat.screen_id          → Screen.screen_id
Show.movie_id           → Movie.movie_id
Show.screen_id          → Screen.screen_id
Show.language_id        → Language.language_id
Booking.user_id         → User.user_id
Booking.show_id         → Show.show_id
Booking_Seat.booking_id → Booking.booking_id
Booking_Seat.seat_id    → Seat.seat_id
Movie_Language.movie_id → Movie.movie_id
Movie_Language.language_id → Language.language_id
Movie_Genre.movie_id    → Movie.movie_id
Movie_Genre.genre_id    → Genre.genre_id
```

## Attributes by Entity

### Core Location Hierarchy
```
City
├── city_id (PK)
├── city_name
└── state

Theatre
├── theatre_id (PK)
├── theatre_name
├── address
├── city_id (FK → City)
└── pincode

Screen
├── screen_id (PK)
├── theatre_id (FK → Theatre)
├── screen_name
└── total_seats
```

### Content & Show Management
```
Movie
├── movie_id (PK)
├── movie_name
├── duration_minutes
├── release_date
├── rating (U/UA/A/R)
├── dimension (2D/3D/IMAX)
└── description

Language
├── language_id (PK)
└── language_name

Genre
├── genre_id (PK)
└── genre_name

Show
├── show_id (PK)
├── movie_id (FK → Movie)
├── screen_id (FK → Screen)
├── language_id (FK → Language)
├── show_date
├── show_time
├── end_time
└── base_price
```

### Seating & Booking
```
Seat
├── seat_id (PK)
├── screen_id (FK → Screen)
├── seat_row
├── seat_number
├── seat_type (NORMAL/PREMIUM/RECLINER)
└── price_multiplier

User
├── user_id (PK)
├── full_name
├── email
└── phone

Booking
├── booking_id (PK)
├── user_id (FK → User)
├── show_id (FK → Show)
├── booking_time
├── total_amount
├── booking_status
└── payment_status

Booking_Seat
├── booking_seat_id (PK)
├── booking_id (FK → Booking)
├── seat_id (FK → Seat)
└── price
```

## Design Patterns Used

1. **Hierarchical Structure**: City → Theatre → Screen → Show
2. **Junction Tables**: For many-to-many relationships
3. **Weak Entity**: Screen depends on Theatre
4. **Computed Attributes**: end_time (can be calculated from show_time + duration)
5. **Lookup Tables**: Language, Genre for normalization
6. **Pricing Strategy**: Base price + seat type multiplier
7. **Status Tracking**: booking_status, payment_status for lifecycle management

## Data Flow Example

**Booking Flow:**
```
User selects:
  City → Theatre → Movie → Show Date
    ↓
  Available Shows (filtered by screen, time)
    ↓
  Select Show → See Available Seats
    ↓
  Select Seats → Calculate Price (base_price × price_multiplier)
    ↓
  Create Booking → Create Booking_Seat entries
    ↓
  Confirm Payment → Update booking_status & payment_status
```
