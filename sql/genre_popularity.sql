-- Average popularity by genre, with and without zero-popularity tracks
SELECT g.track_genre,
    COUNT(*) as tracks,
    ROUND(AVG(popularity),1) as avg_all,
    ROUND(AVG(NULLIF(popularity, 0)), 1) AS avg_no_zeros
    ROUND(100.0 * AVG(t.popularity = 0), 1) AS pct_zero
FROM tracks t
JOIN tracks_genres g ON g.track_id = t.track_id
GROUP BY g.track_genre
ORDER BY avg_all DESC;


