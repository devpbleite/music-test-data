-- =============================================================
-- 03_import_data.sql
-- 1. Carga do CSV na staging via COPY
-- 2. Popula dimensões com valores únicos
-- 3. Popula fato com FK resolvidas
-- =============================================================

COPY staging.music_raw (
    index, title, artist, top_genre, year,
    streams_thousand, energy, danceability, loudness_db,
    liveness, valence, length_duration, acousticness,
    speechiness, popularity
)
FROM 'C:\temp\Music_Test_clean.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    NULL '',
    ENCODING 'UTF8'
);

-- Popula dim_artist com valores únicos
INSERT INTO dw.dim_artist (artist_name)
SELECT DISTINCT artist
FROM staging.music_raw
WHERE artist IS NOT NULL
ON CONFLICT (artist_name) DO NOTHING;

-- Popula dim_genre com valores únicos
INSERT INTO dw.dim_genre (genre_name)
SELECT DISTINCT top_genre
FROM staging.music_raw
WHERE top_genre IS NOT NULL
ON CONFLICT (genre_name) DO NOTHING;

-- Popula fact_streams resolvendo FKs
INSERT INTO dw.fact_streams (
    title, artist_id, genre_id, year,
    streams_thousand, energy, danceability, loudness_db,
    liveness, valence, length_duration, acousticness,
    speechiness, popularity
)
SELECT
    r.title,
    a.artist_id,
    g.genre_id,
    r.year,
    r.streams_thousand,
    r.energy,
    r.danceability,
    r.loudness_db,
    r.liveness,
    r.valence,
    r.length_duration,
    r.acousticness,
    r.speechiness,
    r.popularity
FROM staging.music_raw r
JOIN dw.dim_artist a ON a.artist_name = r.artist
JOIN dw.dim_genre  g ON g.genre_name  = r.top_genre
WHERE r.artist IS NOT NULL
  AND r.top_genre IS NOT NULL;

SELECT COUNT(*) FROM staging.music_raw;

SELECT COUNT(*) FROM dw.dim_artist;
SELECT COUNT(*) FROM dw.dim_genre;
SELECT COUNT(*) FROM dw.fact_streams;
