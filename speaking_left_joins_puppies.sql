-- -- INCLUSIVE

-- ➝ Show all puppies along with their kennels—including those without one?
SELECT *
FROM puppy
LEFT JOIN kennel
USING(kennel_id);

-- ➝ Show all kennels along with their puppies—including empty kennels?
SELECT *
FROM kennel
LEFT JOIN puppy
USING(kennel_id);

-- ➝ Show all puppies along with the tricks they’ve learned—including those that haven’t learned any?
SELECT *
FROM puppy
LEFT JOIN puppy_trick
USING(puppy_id)
LEFT JOIN trick USING(trick_id);

-- ➝ Show all tricks along with the puppies that have learned them—including tricks that no puppy knows?
SELECT *
FROM trick
LEFT JOIN puppy_trick
USING(trick_id);

-- ➝ Show all breeds along with their puppies—including breeds with no puppies?
SELECT *
FROM breed
LEFT JOIN puppy
USING(breed_id);





-- -- EXCLUSIVE

-- ➝ Show me the puppies with no kennel?
SELECT *
FROM puppy
LEFT JOIN kennel
USING(kennel_id)
WHERE kennel_id IS NULL;

-- ➝ Show me the kennels with no puppies?
SELECT *
FROM kennel
LEFT JOIN puppy
USING(kennel_id)
WHERE puppy_id IS NULL;


-- ➝ Show me the puppies who have learned no tricks?
SELECT *
FROM puppy
LEFT JOIN puppy_trick
USING(puppy_id)
WHERE puppy_trick_id IS NULL;


-- ➝ Show me the tricks no puppy has learned?
SELECT *
FROM trick
LEFT JOIN puppy_trick
USING(trick_id)
WHERE puppy_trick_id IS NULL;


-- ➝ Show me the breeds with no puppies?
SELECT *
FROM breed
LEFT JOIN puppy
USING(breed_id)
WHERE puppy_id IS NULL;