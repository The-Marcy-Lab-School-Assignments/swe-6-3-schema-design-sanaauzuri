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
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS attendees;
DROP TABLE IF EXISTS venues;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================



-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================


