-- Netflix Data Analysis SQL Queries
-- Database: SQLite

-- Query 1
SELECT *
FROM netflix
LIMIT 10;

-- Query 2
SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;

-- Query 3
SELECT release_year, COUNT(*) AS total
FROM netflix
GROUP BY release_year
ORDER BY total DESC
LIMIT 10;

-- Query 4
SELECT rating, COUNT(*) AS total
FROM netflix
GROUP BY rating
ORDER BY total DESC
LIMIT 10;

-- Query 5
SELECT country, COUNT(*) AS total
FROM netflix
WHERE country != 'Unknown'
GROUP BY country
ORDER BY total DESC
LIMIT 10;

-- Query 6
SELECT listed_in, COUNT(*) AS total
FROM netflix
GROUP BY listed_in
ORDER BY total DESC
LIMIT 10;

-- Query 7
SELECT release_year, type, COUNT(*) AS total
FROM netflix
GROUP BY release_year, type
ORDER BY release_year;

-- Query 8
SELECT rating, type, COUNT(*) AS total
FROM netflix
GROUP BY rating, type
ORDER BY rating, total DESC;

-- Query 9
SELECT rating, type, COUNT(*) AS total
FROM netflix
WHERE rating NOT IN ('66 min', '74 min', '84 min')
GROUP BY rating, type
ORDER BY rating, total DESC;

-- Query 10
SELECT 
    strftime('%Y', date_added) AS year_added,
    COUNT(*) AS total
FROM netflix
WHERE date_added IS NOT NULL
GROUP BY year_added
ORDER BY year_added;

-- Query 11
SELECT 
    AVG(CAST(REPLACE(duration, ' min', '') AS INTEGER)) AS average_movie_duration
FROM netflix
WHERE type = 'Movie'
  AND duration LIKE '% min';

-- Query 12
SELECT 
    type,
    COUNT(*) AS total_titles
FROM netflix
GROUP BY type;

-- Query 13
SELECT 
    country,
    COUNT(*) AS total_titles
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- Query 14
SELECT 
    listed_in AS genre,
    COUNT(*) AS total_titles
FROM netflix
WHERE listed_in IS NOT NULL
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;

-- Query 15
SELECT 
    release_year,
    COUNT(*) AS total_titles
FROM netflix
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY total_titles DESC
LIMIT 10;

-- Query 16
SELECT 
    release_year,
    type,
    COUNT(*) AS total_titles
FROM netflix
WHERE release_year IS NOT NULL
GROUP BY release_year, type
ORDER BY release_year DESC;

-- Query 17
SELECT 
    rating,
    COUNT(*) AS total_titles
FROM netflix
WHERE rating IS NOT NULL
  AND rating NOT IN ('66 min', '74 min', '84 min')
GROUP BY rating
ORDER BY total_titles DESC;

-- Query 18
SELECT 
    director,
    COUNT(*) AS total_titles
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;
