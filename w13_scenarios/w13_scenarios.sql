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
