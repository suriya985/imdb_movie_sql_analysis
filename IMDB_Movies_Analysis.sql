use project_movie_database;
show tables;
select * from movies limit 10;
select * from directors limit 10;
select * from movies;
select * from directors;
select count(*) as Total_movies from movies;
SELECT * FROM directors
WHERE name IN (
    'James Cameron',
    'Luc Besson',
    'John Woo');
select * from directors where name like 'S%';
SELECT COUNT(*) AS Total_Female_Directors
FROM directors
WHERE gender = 1;
SELECT name
FROM directors
WHERE gender = 1
ORDER BY name
LIMIT 10;
SELECT name
FROM directors
WHERE gender = 1
ORDER BY name
LIMIT 1 OFFSET 9;
SELECT original_title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;
SELECT original_title, budget, revenue
FROM movies
ORDER BY revenue DESC
LIMIT 3;
SELECT original_title, release_date, vote_average
FROM movies
WHERE release_date >= '2000-01-01'
ORDER BY vote_average DESC
LIMIT 1;
describe movies;
SELECT
    m.original_title,
    d.name AS director_name
FROM movies m
INNER JOIN directors d
    ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';
SELECT
    d.name AS director_name,
    COUNT(m.id) AS total_movies
FROM directors d
INNER JOIN movies m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_movies DESC
LIMIT 1;
SELECT
    d.name AS director_name,
    SUM(m.revenue) AS total_revenue
FROM directors d
INNER JOIN movies m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;
describe movies;
describe directors;
select * from directors where name like '%Brenda chapman%';
SELECT
    m.original_title,
    d.name AS director_name
FROM movies m
INNER JOIN directors d
    ON m.director_id = d.id
WHERE d.name LIKE '%Brenda Chapman%';