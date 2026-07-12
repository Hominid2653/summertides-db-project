PRAGMA foreign_keys = ON;

CREATE TABLE attendees (
    attendee_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    phone_number TEXT,
    age INTEGER CHECK(age BETWEEN 18 AND 80),
    city TEXT NOT NULL,
    registration_date TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE artists (
    artist_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    genre TEXT NOT NULL,
    country TEXT NOT NULL
);

CREATE TABLE stages (
    stage_id INTEGER PRIMARY KEY AUTOINCREMENT,
    stage_name TEXT NOT NULL UNIQUE,
    capacity INTEGER NOT NULL CHECK(capacity > 100),
    location TEXT NOT NULL
);

CREATE TABLE vendors (
    vendor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    vendor_name TEXT NOT NULL,
    category TEXT NOT NULL,
    rating INTEGER CHECK(rating BETWEEN 1 AND 5),
    contact_email TEXT UNIQUE NOT NULL
);

CREATE TABLE sponsors (
    sponsor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sponsor_name TEXT NOT NULL,
    contact_email TEXT UNIQUE NOT NULL,
    company_name TEXT,
    industry TEXT
);

CREATE TABLE tickets (
    ticket_id INTEGER PRIMARY KEY AUTOINCREMENT,
    attendee_id INTEGER NOT NULL,
    ticket_type TEXT NOT NULL
        CHECK(ticket_type IN ('Early Bird','Regular','VIP')),
    price REAL NOT NULL CHECK(price >= 0),
    festival_day TEXT NOT NULL,
    purchase_date TEXT DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(attendee_id)
        REFERENCES attendees(attendee_id)
        ON DELETE CASCADE
);

CREATE TABLE performances (
    performance_id INTEGER PRIMARY KEY AUTOINCREMENT,
    artist_id INTEGER NOT NULL,
    stage_id INTEGER NOT NULL,
    performance_date TEXT NOT NULL,
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL,

    CHECK(end_time > start_time),

    FOREIGN KEY(artist_id)
        REFERENCES artists(artist_id)
        ON DELETE CASCADE,

    FOREIGN KEY(stage_id)
        REFERENCES stages(stage_id)
        ON DELETE CASCADE
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    vendor_id INTEGER NOT NULL,
    attendee_id INTEGER NOT NULL,
    sale_date TEXT DEFAULT CURRENT_TIMESTAMP,
    amount REAL NOT NULL CHECK(amount >= 0),
    item TEXT NOT NULL,

    FOREIGN KEY(vendor_id)
        REFERENCES vendors(vendor_id)
        ON DELETE CASCADE,

    FOREIGN KEY(attendee_id)
        REFERENCES attendees(attendee_id)
        ON DELETE CASCADE
);

CREATE TABLE stage_sponsors (
    stage_id INTEGER NOT NULL,
    sponsor_id INTEGER NOT NULL,
    contribution_amount REAL NOT NULL
        CHECK(contribution_amount >= 0),

    PRIMARY KEY(stage_id, sponsor_id),

    FOREIGN KEY(stage_id)
        REFERENCES stages(stage_id)
        ON DELETE CASCADE,

    FOREIGN KEY(sponsor_id)
        REFERENCES sponsors(sponsor_id)
        ON DELETE CASCADE
);

CREATE INDEX idx_tickets_attendee_id
ON tickets(attendee_id);

CREATE INDEX idx_performances_artist_id
ON performances(artist_id);

CREATE INDEX idx_performances_stage_id
ON performances(stage_id);

CREATE INDEX idx_sales_vendor_id
ON sales(vendor_id);

CREATE INDEX idx_sales_attendee_id
ON sales(attendee_id);