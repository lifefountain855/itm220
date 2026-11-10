/* 1) Distributors with no films
Scenario: We want to find distributors that exist in the system but do not have any films attached yet.
 Goal: Show distributor name (and id) for distributors with zero films.
 Tables: distributor , film
 ON hint: distributor.distributor_id matches film.distributor_id
 Filter hint: keep rows where film.film_id IS NULL
 Suggested SELECT: distributor name is the key “report” value
 Sort: distributor name A→Z. */
SELECT distributor_id, name
FROM distributor
LEFT JOIN film as f
USING(distributor_id)
WHERE f.film_id IS NULL
ORDER BY name;


/* 2) Addresses not used by any customer
Scenario: We want to clean up addresses in the database that no customer is using.
 Goal: Show address details for addresses with no customer attached.
 Tables: address , customer
 ON hint: address.address_id matches customer.address_id
 Filter hint: customer.customer_id IS NULL
 Suggested SELECT: show readable address fields (not just an ID)
 Sort: address id. */
SELECT address
FROM address
LEFT JOIN customer as c
USING(address_id)
WHERE c.customer_id IS NULL
ORDER BY address_id;


/* 3) Active customers with no subscription
Scenario: We want a list of active customers who aren’t subscribed to anything.
 Goal: Show customer name + email for active customers with no subscription.
 Tables: customer , subscription
 ON hint: customer.customer_id matches subscription.customer_id
 Filter hint: customer.active = 1 AND subscription.subscription_id IS NULL
 Sort: last name, first name. */
SELECT CONCAT(first_name,' ',last_name), email
FROM customer
LEFT JOIN subscription as s USING(customer_id)
WHERE active = 1 AND s.subscription_id IS NULL;


/* 4) Providers that have customers but no subscriptions
Scenario: A provider may have customers assigned, but nobody is subscribed to it.
 Goal: Show provider name for providers with at least one customer but zero subscriptions. Eliminate repeated providers and show each only once.
 Tables: provider , customer , subscription
 ON hints:
provider.provider_id matches customer.provider_id
provider.provider_id matches subscription.provider_id
 Filter hint: customer.customer_id IS NOT NULL AND subscription.subscription_id IS NULL
 Sort: provider name. */
SELECT DISTINCT provider_name
FROM provider
LEFT JOIN customer as c USING(provider_id)
LEFT JOIN subscription as s USING(provider_id)
WHERE c.customer_id IS NOT NULL and s.subscription_id IS NULL
ORDER BY provider_name;


/* 5) Providers with inventory but no rentals
Scenario: We want providers who offer films but have had no rentals yet.
 Goal: Show provider name and the inventory_id that has never been rented.
 Tables: provider , inventory , rental
 ON hints:
provider.provider_id matches inventory.provider_id
inventory.inventory_id matches rental.inventory_id
 Filter hint: inventory.inventory_id IS NOT NULL AND rental.rental_id IS NULL
 Sort: provider name, inventory id. */
SELECT provider_name, i.inventory_id
FROM provider
LEFT JOIN inventory as i USING(provider_id)
LEFT JOIN rental as r USING(inventory_id)
WHERE i.inventory_id IS NOT NULL and rental_id IS NULL
ORDER BY provider_name, i.inventory_id;


/* 6) Films not offered by any provider
Scenario: The catalog may include films that aren’t available on any provider yet.
 Goal: Show film title + rating + release date for films with no inventory.
 Tables: film , inventory
 ON hint: film.film_id matches inventory.film_id
 Filter hint: inventory.inventory_id IS NULL
 Sort: title A→Z. */
SELECT title, rating, release_date
FROM film
LEFT JOIN inventory as i USING(film_id)
WHERE inventory_id IS NULL
ORDER BY title;


/* 7) Films with no actors listed
Scenario: Some films might be missing cast data.
 Goal: Show film title + release date for films with no rows in film_actor.
 Tables: film , film_actor
 ON hint: film.film_id matches film_actor.film_id
 Filter hint: film_actor.actor_id IS NULL
 Sort: title A→Z. */
SELECT title, release_date, a.actor_id
FROM film
LEFT JOIN film_actor as a USING (film_id)
WHERE a.actor_id is NULL
ORDER BY title;


/* 8) Inventory items that were never rented (more realistic)
Scenario: We want a report of “offerings” that exist but have never been used.
 Goal: Show inventory_id and the film title for inventory rows that have no rental rows.
 Tables: inventory LEFT JOIN rental JOIN film
 ON hints:
inventory.inventory_id matches rental.inventory_id (LEFT JOIN)
inventory.film_id matches film.film_id (JOIN film to get a readable title)
 Filter hint: rental.rental_id IS NULL
 Sort: inventory id. */
SELECT inventory_id, title, rental_id
FROM inventory
LEFT JOIN rental as r USING(inventory_id)
LEFT JOIN film as f USING(film_id)
WHERE rental_id IS NULL
ORDER BY inventory_id;

/* 9) Credit cards not used by any subscription (readable)
Scenario: Customers may have saved cards, but some aren’t used for subscriptions.
 Goal: Show card id, owner id, card type, and card number for cards with no subscription.
 Tables: credit_card , subscription
 ON hint: credit_card.card_id matches subscription.card_id
 Filter hint: subscription.subscription_id IS NULL
 Sort: card id. */
SELECT card_id, owner_id, card_type, card_number
FROM credit_card
LEFT JOIN subscription as s USING(card_id)
WHERE subscription_id IS NULL
ORDER BY card_id;

/* 10) Rentals with no promotion used
Scenario: We want to track rentals that did not use a promo code.
 Goal: Show rental id, rental date, total amount, and promo code (will be NULL) for rentals with no promotion.
 Tables: rental , promotion
 ON hint: rental.promotion_id matches promotion.promotion_id
 Filter hint: promotion.promotion_id IS NULL
 Sort: rental date newest first. */
SELECT rental_id, rental_date, total_amount, code
FROM rental
LEFT JOIN promotion as p USING(promotion_id)
WHERE promotion_id IS NULL
ORDER BY rental_date DESC;


/* Stretch Challenge (1 point):
Scenario: Finance wants to flag credit cards on file that have never actually been used for anything — no rental, no subscription — as candidates for cleanup.
Goal: Show card_id, owner_id for credit cards that have never been used for a rental and never been used for a subscription.
Hint: You'll need to LEFT JOIN to two different tables from credit_card, and check both are unmatched. */
SELECT c.card_id, owner_id
FROM credit_card AS c
LEFT JOIN subscription AS s USING(card_id)
LEFT JOIN rental AS r USING(card_id)
WHERE subscription_id IS NULL OR rental_id IS NULL
ORDER BY card_id;