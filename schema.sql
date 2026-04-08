-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: D. Event Ticketing
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c event_db


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS attendees;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS venues;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE venues (
    venue_id    SERIAL  PRIMARY KEY,
    name        TEXT    NOT NULL,
    state       TEXT    NOT NULL,
    is_host     BOOLEAN DEFAULT TRUE
);

CREATE TABLE events (
    event_id      SERIAL    PRIMARY KEY,
    name          TEXT      NOT NULL,
    date          TEXT      NOT NULL,
    venue_id      INTEGER REFERENCES venues(venue_id)
);

CREATE TABLE attendees (
    attendee_id   SERIAL PRIMARY KEY,
    name          TEXT   NOT NULL,
    email         TEXT   NOT NULL,
    phone         TEXT
);

CREATE TABLE tickets (
    ticket_id   SERIAL  PRIMARY KEY,
    attendee_id INTEGER REFERENCES attendees(attendee_id),
    event_id    INTEGER REFERENCES events(event_id),
    price       NUMERIC(5, 2),
    UNIQUE(attendee_id, event_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO venues (name, state, is_host) VALUES 
('Apollo Theatre', 'NY', TRUE),
('Vegas Sphere', 'NV', TRUE),
('Red Rocks Amphitheatre', 'CO', TRUE);

INSERT INTO events (name, date, venue_id) VALUES 
('Apollo Comedy Club', 'May 7', 1),
('The Wizard of Oz at Sphere', 'Apr 11', 2),
('Khalid: Its Always Summer Somewhere Tour', 'May 18', 3);

INSERT INTO attendees (name, email, phone) VALUES
('Ellie', 'elo3@yahoo.com', '333-333-3333'),
('Aaron', 'aaronm@icloud.com', '888-888-8888'),
('Sarai', 'rai@outlook.com', '111-111-1111');

INSERT INTO tickets (attendee_id, event_id, price) VALUES
('2', '1', '30.00'),
('3', '2', '95.00'),
('1', '3', '63.00');
