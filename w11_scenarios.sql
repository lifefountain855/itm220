/* 1) Above-average films (.5 point)

Scenario: You want to feature films that rate better than the overall average IMDb score.
Goal: Show film_id, title, imdb_score for films where imdb_score is greater than the average imdb_score of all films.
Use case: "Top picks" list that adapts as the catalog changes.
Hint: Use a scalar subquery in WHERE with the AVG() function.
Sort: imdb_score DESC, title ASC. */
SELECT film_id, title, imdb_score
FROM film
WHERE (SELECT AVG(f2.imdb_score) as avg_score FROM film f2) < imdb_score
ORDER BY imdb_score DESC, title ASC;

/* 2) Customers who have had a refund (.5 point)
Scenario: You're auditing accounts that requested a refund.
Goal: Show customer_id, first_name, last_name, email for customers whose customer_id appears in the purchase table with status = 'REFUNDED'.
Use case: support/QA follow-up list.
Hint: In your WHERE clause, use IN (subquery listing customer_ids in the purchase table where status = 'REFUNDED'). */
SELECT customer_id, first_name, last_name, email
from customer c
WHERE customer_id IN (SELECT customer_id FROM purchase p WHERE status = 'REFUNDED');


/* 3) “Recent purchases” list (1 point)
Scenario: You're building a dashboard section showing purchases from the last 30 days.
Goal: Use a CTE named recent_purchases that selects paid purchases where purchase_date >= CURDATE() - INTERVAL 30 DAY, then select from that CTE to show purchase_id, customer_id, purchase_date, purchase_total.
Use case: makes complex reports easier to read/reuse.
Hint: WITH recent_purchases AS (...) SELECT ... FROM recent_purchases ...
Sort: purchase_date DESC. */
WITH recent_purchases AS (
    SELECT * 
    from purchase
    where status = 'PAID'
    AND purchase_date >= CURDATE() - INTERVAL 30 DAY
)
SELECT purchase_id, customer_id, purchase_date, purchase_total
FROM recent_purchases
ORDER BY purchase_date DESC;


/* 4) Provider catalog coverage report (2 points)
Scenario: You want a clean report: each provider and how many films they offer, plus the average IMDb score of their catalog.
 Goal: Build a CTE that joins provider → inventory → film and produces rows of (provider_id, provider_name, film_id, imdb_score). Then in the outer query, group by provider and compute:
number of films offered
average IMDb score
 Use case: “Which provider has the largest and best-rated catalog?”
 Hint: The outer query should be short because the CTE does the heavy lifting.
 Sort: films offered DESC, then avg score DESC. */
WITH provider_film_inv AS (
	SELECT provider_id, provider_name, film_id, imdb_score
	FROM provider p
	INNER JOIN inventory i USING(provider_ID)
	INNER JOIN film f USING(film_id)
)
SELECT provider_name, count(DISTINCT film_id) as film_count, AVG(imdb_score) as avg_score
FROM provider_film_inv
GROUP BY provider_id
ORDER BY film_count DESC, avg_score DESC;


/* 5) Providers that carry an “Avengers” title (2 points)
Scenario: You want to know which providers carry movies in a specific franchise.
Goal: List distinct provider_id, provider_name for providers whose inventory includes a film where title LIKE 'Avengers%'.
Use case: franchise availability check.
Hint: Use a subquery that finds film_ids matching Avengers, then use it to filter inventory:
●      WHERE inventory.film_id IN (SELECT film_id FROM film WHERE title LIKE 'Avengers%')
●      Use SELECT DISTINCT — a provider carrying more than one Avengers title would otherwise show up twice. */
SELECT distinct provider_id, provider_name from provider
INNER JOIN inventory i USING(provider_id)
WHERE i.film_id IN (SELECT film_id FROM film WHERE title LIKE 'Avengers%');


/* 6) Films that are NOT offered by any provider in the customer’s library provider set (2 points)
Scenario: A customer may own films from certain providers - we want to find films that are not available from any of those providers (content gap).
 Goal: For a specific customer (pick one customer_id such as 103), list films that are not offered by any provider that customer has in customer_library.
 Use case: “We can’t stream this through your providers” notice / content gap analysis.
 Hint: Use a NOT IN subquery:
Providers for the customer: (SELECT provider_id FROM customer_library WHERE customer_id = 103)
Then exclude films whose inventory has provider_id in that set
 Sort: title asc. */
SELECT film_id, title 
FROM film
WHERE film_id NOT IN (
    SELECT film_id 
    FROM inventory 
    WHERE provider_id IN (
        SELECT provider_id 
        FROM customer_library 
        WHERE customer_id = 103
    )
)
ORDER BY title ASC;


/* 7) Films offered by “small catalog” providers (2 points)
Scenario: We want to spotlight “niche” providers that have a smaller catalog. To do that, we first need to identify which providers offer fewer than 11 films, then list the films they carry.
Goal: List film_id and title for films that are offered by any provider whose catalog contains fewer than 11 distinct films.
Use case: Helps build a “Hidden Gems from Smaller Providers” feature and supports catalog planning.
Hint:
Use a subquery to find the provider_ids with small catalogs using GROUP BY provider_id and HAVING COUNT(DISTINCT film_id) < 11.
Then use that subquery inside an IN (...) to filter the inventory table.
Finally, join to film so your report shows readable titles (not just IDs).
Sort: title A→Z.*/
SELECT DISTINCT film_id, title from inventory
INNER JOIN film USING(film_id)
WHERE provider_id IN (SELECT provider_id from inventory GROUP BY provider_id HAVING COUNT(DISTINCT film_id) < 11)
ORDER BY title;



/*8. Stretch Challenge (1 point):
Scenario: Curation wants to know which categories are pulling their weight quality-wise compared to the catalog as a whole.
Goal: Show category name and average IMDb score for categories whose average IMDb score is higher than the overall average IMDb score across all films — sorted by average score descending.
Hint: You'll need a scalar subquery for the overall average, used inside HAVING. */
SELECT AVG(imdb_score) AS avg_score, name AS category from category
INNER JOIN film_category USING(category_id)
INNER JOIN film f USING(film_id)
GROUP BY name
HAVING avg_score > (SELECT AVG(imdb_score) from film)
ORDER BY avg_score DESC;



/* BONUS (2 points extra credit)
9. Films with above-average IMDb score within their own distributor (correlated subquery)
Scenario: We want to build a “Best of each distributor” list. Instead of comparing films to the whole catalog, we compare each film to the average IMDb score within its own distributor.
Goal: Show film_id, title, distributor name, and imdb_score for films whose imdb_score is higher than the average imdb_score for that same distributor.
Use case: Helps identify standout titles for each distributor without unfairly comparing across very different catalogs.

Hint:
Join film to distributor so the report shows a readable distributor name.

Use a correlated subquery that computes the average score for the film’s distributor_id:
 WHERE f.imdb_score > (SELECT AVG(...) FROM film f2 WHERE . . .)

The correlation will be on distributor_id.

Sort: distributor name, then imdb_score DESC. */
SELECT film_id, title, name AS distributor_name, imdb_score
FROM film
INNER JOIN distributor d1 USING(distributor_id)
WHERE imdb_score > (
	SELECT AVG(imdb_score) FROM film f2
    WHERE f2.distributor_id = d1.distributor_id
)
ORDER BY name, imdb_score DESC;