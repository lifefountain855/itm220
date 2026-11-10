drop database retro_replay;
create schema retro_replay;
use retro_replay;

/* tables needed:
customer
cashier
store location
condition type
console
genre
 */

CREATE TABLE IF NOT EXISTS condition_type (
  condition_id INT AUTO_INCREMENT PRIMARY KEY,
  condition_name VARCHAR(45)
); 
INSERT INTO condition_type (condition_name) VALUES
('Loose'),('Boxed'),('Cart Only');

CREATE TABLE IF NOT EXISTS genre_type (
  genre_id INT AUTO_INCREMENT PRIMARY KEY,
  genre VARCHAR(45)
); 
INSERT INTO genre_type (genre) VALUES
('Platformer'),('Racing'),('RPG'),('Puzzle'),('Shooter'),('Action-Adventure');

CREATE TABLE IF NOT EXISTS console_type (
  console_id INT AUTO_INCREMENT PRIMARY KEY,
  console VARCHAR(45)
); 
INSERT INTO console_type (console) VALUES
('NES'),('SNES'),('SEGA Genesis'),('Game Boy'),('Atari 2600');

CREATE TABLE IF NOT EXISTS store_location (
  location_id INT AUTO_INCREMENT PRIMARY KEY,
  location VARCHAR(45)
); 
INSERT INTO store_location (location) VALUES
('Boise'),('Nampa');

CREATE TABLE IF NOT EXISTS cashier (
  cashier_id INT AUTO_INCREMENT PRIMARY KEY,
  cashier_name VARCHAR(45)
); 
INSERT INTO cashier (cashier_name) VALUES
('T. Reyes'),('M. Patel');

CREATE TABLE IF NOT EXISTS customer (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(45),
  email VARCHAR(45),
  phone_number VARCHAR(45)
); 
INSERT INTO customer (customer_name,email,phone_number) VALUES
('Alex Morgan','alex.morgan@email.com','208-555-0141'),
('Jordan Lee','jordan.lee@email.com','208-555-0198'),
('Priya Shah','priya.shah@email.com','208-555-0177'),
('Sam Carter','sam.carter@email.com','208-555-0182'),
('Taylor Kim','taylor.kim@email.com','208-555-0166');

/* 
tables w fk:

game - {genre}
unit_price - {game,condition}
sale - {customer,game,console,condition,cashier,location}
inventory - {game,console,condition} price
 */

CREATE TABLE IF NOT EXISTS game (
    game_id INT AUTO_INCREMENT PRIMARY KEY,
    game_name VARCHAR(45),
    release_year YEAR,
    genre_id INT,
    console_id INT,
    FOREIGN KEY (genre_id) REFERENCES genre_type(genre_id),
    FOREIGN KEY (console_id) REFERENCES console_type(console_id)
);
INSERT INTO game (game_name,release_year,genre_id,console_id) VALUES
('Super Pixel Quest',1989,1,1),
('Neon Drift 2',1994,2,2),
('Dungeon Byte',1992,3,3),
('Monster Match',1991,4,4),
('Laser Harbor',1982,5,5),
('Metroid',1986,6,1);

CREATE TABLE IF NOT EXISTS unit_price(
    unit_price_id INT AUTO_INCREMENT PRIMARY KEY,
    game_id INT,
    condition_id INT,
    list_price DECIMAL(5,2),
    FOREIGN KEY (game_id) REFERENCES game(game_id),
    FOREIGN KEY (condition_id) REFERENCES condition_type(condition_id)
);
INSERT INTO unit_price (game_id,condition_id,list_price) VALUES
(1,1,39.99),
(1,2,59.99),
(2,1,29.99),
(2,3,34.99),
(3,2,74.99),
(3,1,49.99),
(4,1,24.99),
(4,2,44.99),
(5,1,19.99),
(5,2,29.99),
(6,1,34.99),
(6,2,54.99);


CREATE TABLE IF NOT EXISTS sale (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_date DATE,
    customer_id INT,
    game_id INT,
    condition_id INT,
    cashier_id INT,
    location_id INT,
    discount INT,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (game_id) REFERENCES game(game_id),
    FOREIGN KEY (condition_id) REFERENCES condition_type(condition_id),
    FOREIGN KEY (cashier_id) REFERENCES cashier(cashier_id),
    FOREIGN KEY (location_id) REFERENCES store_location(location_id)
);
INSERT INTO sale (customer_id,sale_date,game_id,condition_id,cashier_id,location_id,discount) VALUES
(1,'2026-02-01',1,1,1,1,0),
(1,'2026-02-01',4,1,1,1,5),
(2,'2026-02-02',2,1,2,1,0),
(3,'2026-02-02',3,1,2,1,0),
(2,'2026-02-03',5,1,1,2,0),
(4,'2026-02-03',1,2,1,1,10),
(3,'2026-02-04',4,2,2,2,0),
(5,'2026-02-04',2,3,2,1,0),
(1,'2026-02-05',3,2,1,1,15),
(5,'2026-02-05',5,2,2,1,0),
(4,'2026-02-06',6,1,1,1,0);

CREATE TABLE IF NOT EXISTS inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    game_id INT,
    condition_id INT,
    on_hand INT,
    shelf_location VARCHAR(5),
    reorder_level INT,
    FOREIGN KEY (game_id) REFERENCES game(game_id),
    FOREIGN KEY (condition_id) REFERENCES condition_type(condition_id)
);
INSERT INTO inventory (game_id,condition_id,on_hand,shelf_location,reorder_level) VALUES
(1,1,3,'A1',2),
(1,2,1,'A2',1),
(2,1,4,'B1',2),
(2,3,2,'B2',1),
(3,2,1,'C1',1),
(3,1,2,'C2',1),
(4,1,5,'D1',3),
(4,2,1,'D2',1),
(5,1,6,'E1',2),
(5,2,2,'E2',1),
(6,1,4,'F1',2),
(6,2,1,'F2',1);