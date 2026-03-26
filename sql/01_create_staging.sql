-- =============================================================
-- 01_create_staging.sql
-- Tabela staging: recebe o CSV exatamente como está (raw)
-- =============================================================

CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS dw;

DROP TABLE IF EXISTS staging.music_raw;

CREATE TABLE staging.music_raw (
    index            INTEGER,
    title            TEXT,
    artist           TEXT,
    top_genre        TEXT,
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
