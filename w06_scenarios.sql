-- 1) Film catalog by distributor
SELECT film_id, title, rating, d.name, release_date
FROM film
INNER JOIN distributor as d
USING(distributor_id)
WHERE rating = 'PG-13'
ORDER BY release_date DESC;

-- 2) Active customers with address
SELECT first_name, last_name, a.address, customer_id
FROM customer
INNER JOIN address as a
USING(address_id)
where active = 1
ORDER BY last_name, first_name;

-- 3) Film languages
SELECT film_id, title, film.language_iso_639_1, language.english_name 
FROM film
INNER JOIN language
USING(language_iso_639_1)
ORDER BY title;


-- 4) Purchased film lines
SELECT purchase_item_id, purchase_id, title, unit_price
FROM purchase_item
INNER JOIN film
USING(film_id)
ORDER BY purchase_id DESC, title;


-- 5) Current‑year customer purchases (with customer names)
SELECT purchase_id, purchase_date, purchase_total, first_name, last_name
FROM purchase
INNER JOIN customer
USING(customer_id)
WHERE active = 1 AND purchase_date LIKE '2026%'
ORDER BY purchase_date;




-- B) Three‑table INNER JOINs (Complete 5 out of 6)

-- 7) Providers carrying "Avengers" films
SELECT distinct i.provider_id, p.provider_name
FROM film
INNER JOIN inventory as i
USING(film_id)
INNER JOIN provider as p
USING(provider_id)
WHERE title LIKE 'Avengers%'
ORDER BY provider_name;

-- 8) Films by category (adventure)
SELECT f.film_id, f.title, c.name
FROM film as f
INNER JOIN film_category as fc
USING(film_id)
INNER JOIN category as c
USING(category_id)
WHERE c.name = 'ADVENTURE'
ORDER BY title;


-- 9) Cast lookup for last name SMITH
SELECT film.film_id, title, first_name, last_name
FROM film
INNER JOIN film_actor
USING(film_id)
INNER JOIN actor
USING(actor_id)
WHERE last_name = 'SMITH'
ORDER BY title, last_name, first_name;


-- 10) Purchase lines with film and purchase totals
SELECT purchase_id, purchase_item_id, title, unit_price, purchase_total
FROM purchase
INNER JOIN purchase_item
USING(purchase_id)
INNER JOIN film
USING(film_id)
WHERE status = 'PAID'
ORDER BY purchase_id DESC, purchase_item_id;


-- 11) Completed rentals by film
SELECT rental_id, title, rental_date, return_date
FROM rental
INNER JOIN inventory
USING(inventory_id)
INNER JOIN film
USING(film_id)
WHERE return_date IS NOT NULL AND paid_at IS NOT NULL
ORDER BY return_date DESC;


-- Stretch Challenge (1 point):
SELECT film_id, title, name, release_date
FROM film
INNER JOIN distributor
USING(distributor_id)
WHERE release_date >= '2016-01-01'
    AND rating = 'PG-13'
ORDER BY release_date DESC;