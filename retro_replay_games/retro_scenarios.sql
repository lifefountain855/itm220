-- Scenario 1) Sale Summary

SELECT CONCAT(UPPER(customer_name),' - ',game_name,'(',console,')') as description, condition_name, ROUND(list_price) as rounded_price
FROM sale as s
INNER JOIN customer as cu USING(customer_id)
INNER JOIN game as g USING(game_id)
INNER JOIN condition_type as co USING(condition_id)
INNER JOIN console_type as ct
ON g.console_id = ct.console_id
INNER JOIN unit_price as u
ON g.game_id = u.game_id
AND s.condition_id = u.condition_id
INNER JOIN store_location as l USING(location_id)
ORDER BY rounded_price DESC;

-- Scenario 2) Reorder Report
SELECT game_name, console, condition_name, on_hand, reorder_level,
    CASE WHEN on_hand = 0 THEN 'URGENT'
    ELSE 'REORDER' END priority
FROM inventory as i
INNER JOIN game as g USING(game_id)
INNER JOIN console_type as ct ON g.console_id = ct.console_id
INNER JOIN condition_type as co USING(condition_id)
ORDER BY reorder_level, condition_name, game_name;

-- Scenario 3) Genre Catalog Descriptions
SELECT customer_name, CONCAT(game_name,' (',genre,') ') as game_genre_desc, DATE_FORMAT(sale_date,'%M %Y') as sale_month_year
FROM sale
INNER JOIN game as g USING(game_id)
INNER JOIN customer as c USING(customer_id)
INNER JOIN genre_type as gt ON g.genre_id = gt.genre_id
ORDER BY customer_name, sale_date;

-- Scenario 4)
SELECT sale_date, cashier_name, 
        location, customer_name,
        game_name, console, condition_name,
        ROUND(list_price-discount,2) as final_price
FROM sale as s
INNER JOIN cashier USING(cashier_id)
INNER JOIN store_location USING(location_id)
INNER JOIN customer USING(customer_id)
INNER JOIN game as g USING(game_id)
INNER JOIN console_type as ct ON g.console_id = ct.console_id
INNER JOIN condition_type USING(condition_id)
INNER JOIN unit_price as u
    ON u.game_id = g.game_id
    AND u.condition_id = s.condition_id
ORDER BY sale_date;