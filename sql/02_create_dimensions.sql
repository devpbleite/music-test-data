-- =============================================================
-- 02_create_dimensions.sql
-- Tabelas dimensão e fato derivadas da staging
-- =============================================================

-- Dimensão: Artista
DROP TABLE IF EXISTS dw.dim_artist CASCADE;
CREATE TABLE dw.dim_artist (
    artist_id   SERIAL PRIMARY KEY,
    artist_name TEXT NOT NULL UNIQUE
);

-- Dimensão: Gênero
DROP TABLE IF EXISTS dw.dim_genre CASCADE;
CREATE TABLE dw.dim_genre (
    genre_id   SERIAL PRIMARY KEY,
    genre_name TEXT NOT NULL UNIQUE
);

-- Fato: Streams por música/ano
DROP TABLE IF EXISTS dw.fact_streams CASCADE;
CREATE TABLE dw.fact_streams (
    stream_id        SERIAL PRIMARY KEY,
    title            TEXT,
    artist_id        INTEGER REFERENCES dw.dim_artist(artist_id),
    genre_id         INTEGER REFERENCES dw.dim_genre(genre_id),
    year             INTEGER,
    streams_thousand INTEGER,
    energy           INTEGER,
    danceability     INTEGER,
    loudness_db      INTEGER,
    liveness         INTEGER,
    valence          INTEGER,
    length_duration  INTEGER,
    acousticness     INTEGER,
    speechiness      INTEGER,
    popularity       INTEGER
);
