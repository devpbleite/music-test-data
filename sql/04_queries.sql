-- =============================================================
-- 04_queries.sql
-- Consultas do desafio (questões 3 a 6)
-- =============================================================


-- -------------------------------------------------------------
-- Q3. Total de streams por gênero
-- -------------------------------------------------------------
SELECT
g.genre_name AS genero,
SUM(f.streams_thousand) AS total_streams_mil
FROM dw.fact_streams f
JOIN dw.dim_genre g USING (genre_id)
GROUP BY g.genre_name
ORDER BY total_streams_mil DESC;


-- -------------------------------------------------------------
-- Q4. Média de streams por gênero
-- -------------------------------------------------------------
SELECT
g.genre_name AS genero,
ROUND(AVG(f.streams_thousand), 2) AS media_streams_mil
FROM dw.fact_streams f
JOIN dw.dim_genre g USING (genre_id)
GROUP BY g.genre_name
ORDER BY media_streams_mil DESC;


-- -------------------------------------------------------------
-- Q5. Total de streams por artista em cada ano
-- -------------------------------------------------------------
SELECT
a.artist_name AS artista,
f.year AS ano,
SUM(f.streams_thousand) AS total_streams_mil
FROM dw.fact_streams f
JOIN dw.dim_artist a USING (artist_id)
WHERE f.year IS NOT NULL
GROUP BY a.artist_name, f.year
ORDER BY a.artist_name, f.year;


-- -------------------------------------------------------------
-- Q6. Tabela completa com artista e gênero anonimizados (por ID)
-- -------------------------------------------------------------
SELECT
    f.stream_id,
    f.title,
    f.artist_id,        -- anonimizado: apenas o ID, sem o nome
    f.genre_id,         -- anonimizado: apenas o ID, sem o nome
    f.year,
    f.streams_thousand,
    f.energy,
    f.danceability,
    f.loudness_db,
    f.liveness,
    f.valence,
    f.length_duration,
    f.acousticness,
    f.speechiness,
    f.popularity
FROM dw.fact_streams f
ORDER BY f.stream_id;
