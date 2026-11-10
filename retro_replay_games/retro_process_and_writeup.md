# RETRO REPLAY GAMES

## Process of population

I manually copied data into INSERT statements as shown in `retro_create.sql` 

## Table split and business rules

One of the most important pieces of this database is the relation of games to the other data, it is central. Per the business rules and data provided, games always have one genre and one console. This is reflected in the table `game` as it is the only table with foreign key references to the `genre_type` and `console_type` tables. Because of rule 6 and 7 the `cashier`, `store_location`, and `sale` are separate tables.

## Queries and tables
- tables and inserts: `retro_create.sql`
- 4 required queries: `retro_scenarios.sql`
- stretch challenges: `retro_stretch.sql`