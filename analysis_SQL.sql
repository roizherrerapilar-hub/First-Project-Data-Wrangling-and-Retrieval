CREATE DATABASE movies_project; 
USE movies_project;
SHOW tables;

DESCRIBE movies;
DESCRIBE api_movies;
DESCRIBE ratings_grouped;
DESCRIBE links;

#Hipótesis 1. ¿Existe relacion entre el presupuesto y la valoracion de las peliculas?
CREATE VIEW budget_rating_analysis AS
SELECT
    m.title,
    m.budget,
    m.vote_average,
    a.imdbrating,
    a.imdbvotes,
    rg.rating_mean,
    rg.rating_count
FROM movies AS m
INNER JOIN api_movies AS a
    ON m.title = a.title
LEFT JOIN links AS l
    ON m.id = l.tmdbid
LEFT JOIN ratings_grouped AS rg
    ON l.movieid = rg.movieid;

DROP VIEW IF EXISTS budget_rating_analysis;

SELECT title, COUNT(*) AS total
FROM api_movies
GROUP BY title
HAVING COUNT(*) > 1;

SELECT title, COUNT(*) AS total
FROM movies
GROUP BY title
HAVING COUNT(*) > 1;

#Haciendo este join veo que los titulos de peliculas se duplican, por lo que hemos analizado donde estaba el problema y volvemos a hacer el join pero considerando valores unicos en title.
CREATE VIEW movies_unique AS
SELECT
    title,
    MAX(id) AS id,
    MAX(budget) AS budget,
    MAX(revenue) AS revenue,
    MAX(genres) AS genres,
    MAX(vote_average) AS vote_average,
    MAX(vote_count) AS vote_count,
    MAX(release_date) AS release_date,
    MAX(runtime) AS runtime
FROM movies
GROUP BY title;

SELECT *
FROM movies_unique
LIMIT 10;

SELECT title, COUNT(*)
FROM movies_unique
GROUP BY title
HAVING COUNT(*) > 1;

CREATE VIEW budget_rating_analysis AS
SELECT
    m.title,
    m.budget,
    m.vote_average,
    a.imdbrating,
    a.imdbvotes,
    rg.rating_mean,
    rg.rating_count
FROM movies_unique AS m
INNER JOIN api_movies AS a
    ON m.title = a.title
LEFT JOIN links AS l
    ON m.id = l.tmdbid
LEFT JOIN ratings_grouped AS rg
    ON l.movieid = rg.movieid
WHERE m.budget > 0;

SELECT *
FROM budget_rating_analysis
LIMIT 20;

SELECT 
    COUNT(*) AS total_movies,
    AVG(budget) AS avg_budget,
    AVG(vote_average) AS avg_tmdb_rating,
    AVG(imdbrating) AS avg_imdb_rating,
    AVG(rating_mean) AS avg_user_rating
FROM budget_rating_analysis;

SELECT *
FROM budget_rating_analysis
ORDER BY budget DESC
LIMIT 10;

SELECT
    title,
    budget,
    imdbrating,
    ROUND(rating_mean, 2)
FROM budget_rating_analysis
ORDER BY imdbrating DESC
LIMIT 10;

SELECT
    CASE
        WHEN budget < 10000000 THEN 'Low Budget'
        WHEN budget BETWEEN 10000000 AND 50000000 THEN 'Medium Budget'
        ELSE 'High Budget'
    END AS budget_category,
    ROUND(AVG(imdbrating), 2) AS avg_imdb_rating,
    ROUND(AVG(rating_mean), 2) AS avg_user_rating,
    COUNT(*) AS total_movies
FROM budget_rating_analysis
GROUP BY budget_category;

#Podemos ver aqui que a mayor presupuesto, la valoracion de los usuarios es mas baja. Por lo que, rompe la idea de a mayor presupuesto, mejor pelicula. 

#Hipótesis 2. ¿Qué géneros están mejor valorados por el público?
SELECT
    title,
    genres
FROM movies_unique
LIMIT 10;

CREATE VIEW genre_rating_analysis AS
SELECT
    m.genres,
    ROUND(AVG(a.imdbrating), 2) AS avg_imdb_rating,
    ROUND(AVG(rg.rating_mean), 2) AS avg_user_rating,
    COUNT(*) AS total_movies
FROM movies_unique AS m
INNER JOIN api_movies AS a
    ON m.title = a.title
LEFT JOIN links AS l
    ON m.id = l.tmdbid
LEFT JOIN ratings_grouped AS rg
    ON l.movieid = rg.movieid
GROUP BY m.genres;

SELECT *
FROM genre_rating_analysis
WHERE total_movies >= 10
ORDER BY avg_imdb_rating DESC;

#Los generos mejor valorados son : drama, romance y comedy. 

#Hipótesis 3. ¿Qué factores influyen el el éxito de una pelicula? Vamos a considerar como posibles factores: presupuesto, género, duración, ratings, premios. 
CREATE VIEW movie_success_analysis AS
SELECT
    m.title,
    m.genres,
    m.budget,
    m.revenue,
    m.runtime,
    m.vote_average,
    m.vote_count,
    a.imdbrating,
    a.imdbvotes,
    a.metascore,
    a.awards,
    rg.rating_mean,
    rg.rating_count
FROM movies_unique AS m
INNER JOIN api_movies AS a
    ON m.title = a.title
LEFT JOIN links AS l
    ON m.id = l.tmdbid
LEFT JOIN ratings_grouped AS rg
    ON l.movieid = rg.movieid
WHERE m.revenue > 0;

SELECT *
FROM movie_success_analysis
LIMIT 15;

SELECT
    title,
    revenue,
    budget,
    imdbrating,
    rating_mean,
    awards
FROM movie_success_analysis
ORDER BY revenue DESC
LIMIT 15;

#Más presupuesto = mayor beneficio?
SELECT
    title,
    budget,
    revenue
FROM movie_success_analysis
ORDER BY budget DESC;

#Podemos decir que un presupuesto algo no garantiza mayores ingresos. 

#Peliculas con mejor balance de revenue y ratings altos. 
SELECT
    title,
    revenue,
    imdbrating,
    rating_mean,
    awards
FROM movie_success_analysis
WHERE imdbrating >= 7
AND revenue > 200000000
ORDER BY revenue DESC;

#Podemos decir que las peliculas que combinan altos ingresos, buenas valoraciones y nominaciones y/o premios tienden a ser éxitos mas completos y sostenibles. 

#Peliculas con premios tienen mayor exito?
SELECT
    CASE
        WHEN awards = 'N/A'
        OR awards IS NULL
        THEN 'No Awards'
        ELSE 'Has Awards'
    END AS awards_category,
    ROUND(AVG(revenue), 2) AS avg_revenue,
    ROUND(AVG(imdbrating), 2) AS avg_imdb_rating,
    ROUND(AVG(rating_mean), 2) AS avg_user_rating,
    COUNT(*) AS total_movies
FROM movie_success_analysis
GROUP BY awards_category;

#Las peliculas con premios y/o nominaciones tienden a generar mas revenue, tener mejores valoraciones IMDb y recibir mejores ratings de usuarios. Los premios y nominaciones parecen estar relacionados con un mayor éxito comercial y una mejor recepción del público.