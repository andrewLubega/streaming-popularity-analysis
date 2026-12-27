-- Average popularity of explicit tracks compared with the rest
SELECT explicit,
       COUNT(*) AS tracks,
       ROUND(AVG(popularity), 1) AS avg_all,
       ROUND(AVG(NULLIF(popularity, 0)), 1) AS avg_no_zeros
FROM tracks
GROUP BY explicit;