USE cleaning_company;

-- 1
-- This query gets all of the scheduled dates of jobs for all of the cleaners, and if they do not have assigned jobs, it still adds that row with a NULL for the date.
SELECT CONCAT(first_name,' ',last_name) as cleaner_name, hourly_rate, scheduled_date
FROM student_cleaner as c
LEFT JOIN cleaning_job as j
ON j.cleaner_id = c.student_cleaner_id
ORDER BY scheduled_date;

-- 2
-- The following query gets the type, amount, and date of transactions paid for the services. 
SELECT transaction_id, transaction_type, amount, scheduled_date,
    CASE WHEN recurring = 1 THEN 'True'
    ELSE 'False' END recurring
FROM transaction as t
INNER JOIN payment_type as p
ON t.payment_type_id = p.type_id
INNER JOIN cleaning_job as c
USING(job_id)
ORDER BY amount;

-- 3
-- This query gets the amounts, names, and phone numbers of customers and their payment dues for the services done (3 days after their service).
SELECT amount,CONCAT(first_name,' ',last_name) as customer_name, phone_number, ADDDATE(scheduled_date, interval 3 day) as due_date
FROM cleaning_job
INNER JOIN transaction as t
USING(job_id)
INNER JOIN customer as cx
USING(customer_id)
WHERE ROUND(amount) >=150
ORDER BY amount DESC;

-- 4
-- This gets each job that a cleaner completes and their applicable 10% bonus on that job. 
SELECT CONCAT(first_name,' ',last_name) as cleaner_name, email,  CONCAT('$',hourly_rate) as hourly_rate, CONCAT('$',CEIL(amount*0.1)) as bonus
FROM student_cleaner as c
INNER JOIN cleaning_job as j
ON j.cleaner_id = c.student_cleaner_id
INNER JOIN transaction as t
ON j.job_id = t.job_id
ORDER BY bonus;