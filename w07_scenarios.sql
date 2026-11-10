-- 1)
SELECT film_id, title, name, imdb_score, ROUND(imdb_score) as rounded_imdb_score
FROM film
    INNER JOIN distributor
    using(distributor_id)
WHERE rating in ('PG','G','PG-13')
ORDER BY rounded_imdb_score DESC, title;

-- 2)
SELECT film_id, title, runtime, FLOOR(runtime/60) as hours, MOD(runtime,60) as minutes
FROM film
WHERE runtime BETWEEN 95 and 145
ORDER BY runtime DESC;

-- 3)
SELECT purchase_id, first_name, last_name, purchase_total, status, ROUND(purchase_total) as rounded_purchase
FROM purchase
    INNER JOIN customer
    USING(customer_id)
WHERE ROUND(purchase_total) in (8,9) AND status = 'PAID'
ORDER BY rounded_purchase DESC, purchase_date ASC;

-- 4)
SELECT subscription_id, provider_name, plan_name, monthly_price, ROUND(monthly_price*12,2) as annual_price
FROM subscription
    INNER JOIN provider
    USING(provider_id)
WHERE status = 'active'
    AND ROUND(monthly_price*12,2) BETWEEN 60 and 120
ORDER BY annual_price;

-- 5)
SELECT film_id, title, name, release_date, YEAR(release_date) as release_year
FROM film
    INNER JOIN distributor
    USING(distributor_id)
WHERE YEAR(release_date) BETWEEN 2010 AND 2019
ORDER BY release_date, title;

-- 6)
SELECT purchase_id, first_name, last_name, purchase_date, purchase_total
FROM purchase
    INNER JOIN customer
    USING(customer_id)
WHERE YEAR(CURDATE()) = YEAR(purchase_date)
ORDER BY purchase_date;

-- 7)
SELECT subscription_id, provider_name, plan_name, end_date, status
FROM subscription
    INNER JOIN provider
    USING(provider_id)
WHERE end_date IS NOT NULL AND end_date BETWEEN date '2025-06-01' AND DATE_ADD('2025-6-01', interval 30 day)
ORDER BY end_date;

-- 8)
SELECT rental_id, first_name, last_name, rental_date, return_date, DATEDIFF(return_date,rental_date) as days_out
FROM rental
    INNER JOIN customer
    USING(customer_id)
WHERE return_date IS NOT NULL
    AND paid_at IS NOT NULL
    AND DATEDIFF(return_date,rental_date) >= 2
ORDER BY days_out DESC;

-- 9)
SELECT actor_id, CONCAT(first_name,' ',last_name) as actor_name
FROM actor
WHERE last_name LIKE '%son'
ORDER BY last_name, first_name;

-- 10)
SELECT customer_id, first_name, last_name, email, SUBSTRING_INDEX(email,'@',-1) as email_domain, address
FROM customer
    INNER JOIN address
    USING(address_id)
WHERE SUBSTRING_INDEX(email,'@',-1) = 'example.com'
ORDER BY last_name, first_name;


-- Stretch)
SELECT purchase_id, customer_id, purchase_total, round(purchase_total) as rounded_purchase
FROM purchase
    INNER JOIN customer
    USING(customer_id)
WHERE MOD(ROUND(purchase_total),2) = 0
    AND status = 'PAID'
ORDER BY purchase_total DESC;
