/* Starters (1 point each, no joins) */
/* 1) Film count by rating (catalog overview) — 1 point
Scenario: We want to quickly summarize the catalog by rating.
 Goal: Show each film rating and the number of films in that rating.
 Required: COUNT(*) + GROUP BY rating
 Sort: film count DESC. */
SELECT rating, COUNT(*)
FROM film
GROUP BY rating
ORDER BY COUNT(*) DESC; 

/* 2) Average purchase total by status (money check) — 1 point
Scenario: We want to compare typical purchase sizes for paid vs refunded purchases.
 Goal: Show each purchase status, the number of purchases, and the average purchase_total.
 Required: COUNT(*), AVG(purchase_total) + GROUP BY status
 Sort: average DESC. */
SELECT status, COUNT(*), AVG(purchase_total)
FROM purchase
GROUP BY status
ORDER BY AVG(purchase_total) DESC; 


/* With joins (2 points each) */
/* 3) Providers with small catalogs (HAVING) — 2 points
Scenario: We want to highlight providers that offer fewer than 11 movies.
 Goal: Show provider_name and how many films the provider offers, but only include providers offering < 11 films.
 Tables: provider JOIN inventory
 ON hint: provider.provider_id matches inventory.provider_id (ON is the instructions for the match)
 Required: COUNT(DISTINCT inventory.film_id) + GROUP BY provider_name + HAVING
 Sort: film count ASC. */
SELECT provider_name, COUNT(distinct inventory.film_id) as provider_offers_films
FROM provider
INNER JOIN inventory
USING(provider_id) 
GROUP BY provider_name
HAVING COUNT(distinct inventory.film_id) < 11
ORDER BY COUNT(distinct inventory.film_id) ASC;


/* 4) Film count by category — 2 points
Scenario: We want to see which genres/categories appear the most in our catalog.
 Goal: Show category name and the number of films in each category.
 Tables: category JOIN film_category
 ON hint: category.category_id matches film_category.category_id
 Required: COUNT(DISTINCT film_category.film_id) + GROUP BY category.name
 Sort: film count DESC. */
SELECT name, COUNT(DISTINCT film_id) as film_amount
FROM category
INNER JOIN film_category
USING(category_id)
GROUP BY name
ORDER BY COUNT(DISTINCT film_id) DESC;


/* 5) Paid purchase revenue by provider (HAVING) — 2 points
Scenario: We only want providers with enough paid purchases to be meaningful.
 Goal: Show provider_name, number of paid purchases, and total paid revenue, but only include providers with more than 5 paid purchases.
 Tables: provider JOIN purchase
 ON hint: provider.provider_id matches purchase.provider_id
 Filter: purchase.status = 'PAID'
 Required: COUNT(*), SUM(purchase_total) + GROUP BY provider_name + HAVING COUNT(*) > 5
 Sort: total paid revenue DESC. */
SELECT provider_name, COUNT(*) as amount, SUM(purchase_total) as total_revenue
FROM provider
INNER JOIN purchase
USING(provider_id)
WHERE status = 'PAID'
GROUP BY provider_name
HAVING COUNT(*) > 5
ORDER BY SUM(purchase_total) DESC;


/* 6) Average rental length (days) by provider for paid rentals — 2 points
Scenario: We want to compare how long rentals last depending on provider.
 Goal: Show provider_name, number of rentals, and average days out for rentals that were paid and returned.
 Tables: provider JOIN inventory JOIN rental
 ON hints:
provider.provider_id matches inventory.provider_id
inventory.inventory_id matches rental.inventory_id
 Filter: rental.paid_at IS NOT NULL AND rental.return_date IS NOT NULL
 Required: COUNT(*), AVG(DATEDIFF([lookup function requirements])) + GROUP BY provider_name
 Sort: average days out DESC. */
SELECT provider_name, COUNT(*), ROUND(AVG(datediff(return_date,rental_date)),2)
FROM provider
INNER JOIN inventory as i
USING(provider_id)
INNER JOIN rental as r ON i.inventory_id = r.inventory_id  
WHERE r.paid_at IS NOT NULL AND r.return_date IS NOT NULL
GROUP BY provider_name
ORDER BY AVG(datediff(return_date,rental_date)) DESC; 



/* Stretch Challenge (1 point):
Scenario: Curation wants to flag categories that are large in the catalog but not particularly strong-scoring, as candidates for a quality review.
Goal: Show category name, film count, and average IMDb score for categories with more than 40 films and an average IMDb score below 7.9 — sorted by film count descending.
Hint: HAVING can filter on more than one aggregate condition at once with an AND. */
SELECT name, COUNT(*) as film_amount, AVG(imdb_score) as avg_score
FROM category c
INNER JOIN film_category fc
USING(category_id)
INNER JOIN film f ON fc.film_id = f.film_id
GROUP BY name
HAVING COUNT(*) > 40 AND AVG(imdb_score) < 7.9
ORDER BY COUNT(*) DESC;
