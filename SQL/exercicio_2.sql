SHOW DATABASES;

USE sakila;

-- 1

SELECT COUNT(*) AS total_registros
FROM (
    SELECT 
        f.title,
        c.name
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
) AS sub;

-- 2

SELECT COUNT(*) AS total_atores
FROM (
    SELECT 
        a.actor_id
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id
) AS sub;


-- 3

SELECT COUNT(*) AS total_atores
FROM (
    SELECT 
        a.actor_id
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    JOIN film f ON fa.film_id = f.film_id
    WHERE f.length > 120
    GROUP BY a.actor_id
) AS sub;

