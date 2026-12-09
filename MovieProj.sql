USE imdb;

SELECT title 
FROM movies 
WHERE year = 2008;

SELECT birth
FROM people
WHERE name = "Emma Stone";

SELECT title
FROM movies
WHERE year >= 2018
ORDER BY title ASC;

SELECT title, year
FROM movies
WHERE title LIKE "Harry Potter%"
ORDER BY year;

SELECT COUNT(title)
FROM movies
JOIN ratings
ON ratings.movie_id = movies.id
WHERE rating = 10.0;

SELECT AVG(rating)
FROM ratings
JOIN movies
ON ratings.movie_id = movies.id
WHERE year = 2012;

SELECT movies.title, ratings.rating
FROM movies
JOIN ratings
ON ratings.movie_id = movies.id
WHERE ratings.rating IS NOT NULL
AND year = 2010
ORDER BY ratings.rating DESC, movies.title ASC;

SELECT people.name
FROM people
JOIN stars
ON stars.person_id = people.id

JOIN movies
ON movies.id = stars.movie_id
WHERE title = "Toy Story";

SELECT DISTINCT people.name, people.birth
FROM people
JOIN stars
ON stars.person_id = people.id

JOIN movies
ON movies.id = stars.movie_id
WHERE movies.year = 2004
ORDER BY people.birth;

SELECT DISTINCT people.name
FROM people
JOIN directors
ON directors.person_id = people.id

JOIN movies
ON movies.id = directors.movie_id

JOIN ratings
ON ratings.movie_id = movies.id
WHERE rating >= 9.0;

SELECT movies.title
from movies
JOIN stars
ON stars.movie_id = movies.id

JOIN people
ON people.id = stars.person_id

JOIN ratings
ON ratings.movie_id = movies.id
WHERE people.name = "Chadwick Boseman"
ORDER BY rating DESC
LIMIT 5;

SELECT title
FROM movies
JOIN stars ON movies.id = stars.movie_id
JOIN people ON stars.person_id = people.id
WHERE people.name IN ('Johnny Depp', 'Helena Bonham Carter')
GROUP BY movies.id
HAVING COUNT(DISTINCT people.id) = 2;

SELECT DISTINCT p2.name
FROM people AS p1
JOIN stars AS s1 ON p1.id = s1.person_id
JOIN stars AS s2 ON s1.movie_id = s2.movie_id
JOIN people AS p2 ON s2.person_id = p2.id
WHERE p1.name = 'Kevin Bacon'
AND p1.birth = 1958
AND p2.name != 'Kevin Bacon';
    
SELECT m.title, r.rating
FROM movies AS m
JOIN ratings AS r ON m.id = r.movie_id
WHERE r.rating > (SELECT AVG(rating) FROM ratings);

SELECT p1.name AS star1, p2.name AS star2, AVG(r.rating) AS avg_rating
FROM stars s1
JOIN stars s2 ON s1.movie_id = s2.movie_id AND s1.person_id < s2.person_id
JOIN people p1 ON s1.person_id = p1.id
JOIN people p2 ON s2.person_id = p2.id
JOIN ratings r ON s1.movie_id = r.movie_id
GROUP BY star1, star2
ORDER BY avg_rating DESC;

SELECT p.name,
	   MAX(r.rating) AS highest_rating,
       MIN(r.rating) AS lowest_rating,
       MAX(r.rating) - MIN(r.rating) AS rating_diff
FROM stars s
JOIN people p ON s.person_id = p.id
JOIN ratings r ON s.movie_id = r.movie_id
GROUP BY p.name
ORDER BY rating_diff DESC
LIMIT 100;