-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================

DROP DATABASE IF EXISTS music_library;

CREATE DATABASE music_library;

\c music_library


-- ============================================================
-- Step 2: Create the table
-- ============================================================


DROP TABLE IF EXISTS songs;

CREATE TABLE songs (
    song_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    artist TEXT NOT NULL,
    genre TEXT NOT NULL, 
    year INT NOT NULL,
    duration_seconds INT NOT NULL,
    streams INT NOT NULL DEFAULT 0,
    is_favorited BOOLEAN DEFAULT FALSE,
    UNIQUE(title, artist)
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('il vento d''oro', 'Yugo Kanno', 'Jazz', 2018, 295);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('Bohemian Rhapsody', 'Queen', 'Rock', 1975, 355);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('Dirty Deeds Done Dirty Cheap', 'AC/DC', 'Rock', 1976, 232);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('Walk Like an Egyptian', 'The Bangles', 'Pop Rock', 1986, 204);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('Freek''n You', 'Jodeci', 'R&B', 1995, 379);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('Roundabout', 'Yes', 'Progressive Rock', 1971, 509);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('Call of Silence', 'Sawano Hiroyuki', 'Orchestral', 2017, 178);

INSERT INTO songs (title, artist, genre, year, duration_seconds)
VALUES ('COFFEE BEAN', 'Travis Scott', 'Hip-Hop', 2018, 209);