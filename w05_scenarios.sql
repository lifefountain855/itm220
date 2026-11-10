-- Selected: 1-12 + stretch

-- 1
SELECT title,rating
FROM film
WHERE rating IN ('G','PG')
ORDER BY title ASC

-- 2
SELECT customer_id, first_name, last_name, create_date
FROM customer
WHERE create_date >= '2006-02-01'
ORDER BY create_date DESC

-- 3
SELECT purchase_id, customer_id, purchase_total, purchase_date
FROM purchase
WHERE purchase_total BETWEEN 2.99 AND 7.99
ORDER BY purchase_total DESC, purchase_date ASC

-- 4
SELECT film_id, title, rating, runtime
FROM film
WHERE rating IN ('PG','PG-13') AND runtime > 100
ORDER BY runtime DESC

-- 5
SELECT actor_id, first_name, last_name
FROM actor
WHERE last_name LIKE 'S%' AND last_name NOT LIKE 'Sm%'
ORDER BY last_name, first_name

-- 6
SELECT customer_id, first_name, last_name, email
FROM customer
WHERE email NOT LIKE '%.%'
ORDER BY last_name

-- 7
SELECT purchase_id, customer_id, purchase_total, purchase_date
FROM purchase
WHERE purchase_date LIKE '2026-01-11%'
ORDER BY purchase_total DESC

-- 8
SELECT film_id, title, imdb_score, runtime
FROM film
WHERE imdb_score IN (6.5, 7.0, 7.5) AND runtime < 100
ORDER BY imdb_score ASC, title

-- 9
SELECT actor_id, first_name, last_name
FROM actor
WHERE first_name = 'JOHN' OR last_name = 'CARTER'
ORDER BY actor_id DESC

-- 10
SELECT customer_id, first_name, last_name, active
FROM customer
WHERE active = 1 AND last_name <> 'BROWN'
ORDER BY last_name

-- 11
SELECT film_id, title, release_date
FROM film
WHERE release_date >= '2010-01-01' AND release_date < '2015-01-01' AND title LIKE '%LOVE%'
ORDER BY title

-- 12
SELECT purchase_id, customer_id, purchase_total, purchase_date
FROM purchase
ORDER BY purchase_total DESC, purchase_date ASC LIMIT 5

-- stretch
SELECT customer_id, first_name, last_name, create_date
FROM customer
WHERE active = 1 AND (create_date < '2020-01-01' OR first_name LIKE 'J%')
ORDER BY last_name