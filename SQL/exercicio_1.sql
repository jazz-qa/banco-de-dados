SHOW DATABASES;

USE sakila;

-- 1
SELECT 
    f.title AS film,
    c.name AS category
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
ORDER BY f.title;

-- 2

SELECT 
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_filmes
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id
ORDER BY total_filmes DESC;

-- 3

SELECT 
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_filmes
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.length > 120
GROUP BY a.actor_id
ORDER BY total_filmes DESC;