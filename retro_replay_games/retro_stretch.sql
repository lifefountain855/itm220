-- Stretch 1
SELECT CONCAT(customer_name,' bought ',game_name) as description, location, cashier_name,
    CASE WHEN location = 'Boise' THEN 'Local'
    ELSE 'Remote' END local_flag
FROM sale
INNER JOIN cashier USING(cashier_id)
INNER JOIN store_location USING(location_id)
INNER JOIN customer USING(customer_id)
INNER JOIN game as g USING(game_id)
ORDER BY sale_date;


-- Stretch 2
SELECT game_name, genre, console, condition_name, on_hand, reorder_level, list_price,
    CASE WHEN reorder_level >= on_hand THEN 'REORDER'
    ELSE 'OK' END as stock_status,
    CASE WHEN list_price < 30.00 THEN 'Budget'
    WHEN list_price BETWEEN 30.00 AND 49.99 THEN 'Budget'
    ELSE 'Premium' END as price_tier
FROM inventory as i
INNER JOIN game as g USING(game_id)
INNER JOIN genre_type as gt ON g.genre_id = gt.genre_id
INNER JOIN console_type as ct ON g.console_id = ct.console_id
INNER JOIN unit_price as u
    ON u.game_id = g.game_id
    AND u.condition_id = i.condition_id
INNER JOIN condition_type as con ON i.condition_id = con.condition_id
ORDER BY i.game_id;