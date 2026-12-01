# Scenario 1


### Script:

```sql
USE sakila_streaming;

START TRANSACTION;

-- Step 1: Create a new provider (parent row)
INSERT INTO provider (provider_id, provider_name, country, last_update)
VALUES (4001, 'DemoStream', 'US', NOW());

-- Step 2: Offer an existing film on that provider
INSERT INTO inventory (inventory_id, film_id, provider_id, last_update)
VALUES (901, 1, 4001, NOW());

-- Step 3: Record a rental using that inventory row
INSERT INTO rental
(rental_id, customer_id, inventory_id, promotion_id, rental_date, return_date,
base_amount, total_amount, card_id, paid_at, last_update)
VALUES
(801, 1, 901, NULL, NOW(), NULL,
4.99, 4.99, NULL, NULL, NOW());

-- Step 4: Verify inside the transaction (should return rows)
SELECT p.provider_name, i.inventory_id, f.title
FROM provider p
JOIN inventory i ON p.provider_id = i.provider_id
JOIN film f ON i.film_id = f.film_id
WHERE p.provider_id = 4001;

SELECT rental_id, customer_id, inventory_id, rental_date, paid_at
FROM rental
WHERE rental_id = 801;

-- Step 5: Undo everything
ROLLBACK;

-- Step 6: Prove rollback (should return 0 rows)
SELECT * FROM provider WHERE provider_id = 4001;
SELECT * FROM inventory WHERE inventory_id = 901;
SELECT * FROM rental WHERE rental_id = 801;
```

### Proof:

#### Step 4 
![Step 4 #1](step4-1.png) 
![Step 4 #2](step4-2.png) 

#### Step 6
![Step 6 #1](step6-1.png) 
![Step 6 #2](step6-2.png) 
![Step 6 #3](step6-3.png)


# Scenario 2

### Script:

```sql
USE sakila_streaming;

START TRANSACTION;

-- Step 1) Choose values and write them down:
-- customer_id = 8
-- provider_id = 15
-- card_id     = 7
-- film_id_1   = 9
-- film_id_2   = 13

-- Step 2) Choose your NEW ids (use the “ID rule” at the top):
-- purchase_id      = 26
-- purchase_item_id1= 34
-- purchase_item_id2= 35
-- library_id1      = 23
-- library_id2      = 24

-- Step 3) Insert the purchase (total starts as 0.00)
INSERT INTO purchase
(purchase_id, customer_id, provider_id, card_id, purchase_date, status, purchase_total, last_update)
VALUES
(26, 8, 15, 7, NOW(), 'PAID', 0.00, NOW());

-- Step 4) Insert two line items (choose unit_price values)
INSERT INTO purchase_item (purchase_item_id, purchase_id, film_id, unit_price, last_update)
VALUES
(34, 26, 9, 10.89, NOW()),
(35, 26, 13, 12.35, NOW());

-- Step 5) Update purchase_total to equal the sum of its items
-- (Write this UPDATE yourself)
-- UPDATE purchase
-- SET purchase_total = (SELECT SUM(unit_price) FROM purchase_item WHERE purchase_id = _____),
--     last_update = NOW()
-- WHERE purchase_id = _____;

-- Step 6) Grant access in customer_library for both films
INSERT INTO customer_library
(library_id, customer_id, film_id, provider_id, purchase_id, acquired_date, status, last_update)
VALUES
(23, 8, 9, 15, 26, NOW(), 'ACTIVE', NOW()),
(24, 8, 13, 15, 26, NOW(), 'ACTIVE', NOW());

-- Step 7) Verify inside the transaction (should return rows)
SELECT purchase_id, customer_id, provider_id, status, purchase_total
FROM purchase
WHERE purchase_id = 26;

SELECT purchase_item_id, purchase_id, film_id, unit_price
FROM purchase_item
WHERE purchase_id = 26;

SELECT library_id, customer_id, film_id, provider_id, purchase_id, status
FROM customer_library
WHERE purchase_id = 26;

-- Step 8) Undo everything
ROLLBACK;

-- Step 9) Prove rollback (should return 0 rows)
SELECT * FROM purchase WHERE purchase_id = 26;
SELECT * FROM purchase_item WHERE purchase_id = 26;
SELECT * FROM customer_library WHERE purchase_id = 26;

```

### Proof:

#### Step 7 
![Step 7 #1](step7-1.png) 
![Step 7 #2](step7-2.png) 
![Step 7 #3](step7-3.png) 

#### Step 9
![Step 9 #1](step9-1.png) 
![Step 9 #2](step9-2.png) 
![Step 9 #3](step9-3.png)