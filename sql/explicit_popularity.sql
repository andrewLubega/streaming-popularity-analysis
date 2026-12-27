-- Average popularity by explicit tracks compared with the rest
SELECT explicit,
    COUNT(*) as tracks,
    ROUND(AVG(popularity),1) as avg_all
    ROUND(AVG(NULLIF(popularity, 0)), 1) as avg_no_zeros
FROM tracks
GROUP BY explicit;