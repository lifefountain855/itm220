/* 1. Get all jobs, even those that dont have any cleaner assigned */
SELECT scheduled_date, CONCAT(first_name,' ',last_name) as cleaner_name, email
FROM cleaning_job c
LEFT JOIN student_cleaner s on s.student_cleaner_id = c.cleaner_id
ORDER BY scheduled_date DESC;

/* 2. Get cleaning payments and show customers even if they have no scheduled jobs, or those jobs have no transaction */
SELECT CONCAT(first_name,' ',last_name) as customer_name, scheduled_date, amount
FROM customer c
LEFT JOIN cleaning_job using(customer_id)
LEFT JOIN transaction USING(job_id)
ORDER BY scheduled_date DESC, customer_id;

/* 3. Show the amounts for each transaction of each payment type, even if the payment type doesn't have any transactions */
SELECT transaction_type, amount, scheduled_date
FROM payment_type p
LEFT JOIN transaction t ON t.payment_type_id = p.type_id
LEFT JOIN cleaning_job USING(job_id)
ORDER BY scheduled_date DESC, amount DESC;

/* 4. Show student cleaners an their payments, even if they have no jobs, and even if those jobs do not have transactions. */
SELECT CONCAT(first_name,' ',last_name) as cleaner_name
FROM student_cleaner s
LEFT JOIN cleaning_job j on s.student_cleaner_id = j.cleaner_id
LEFT JOIN transaction t USING(job_id)
ORDER BY cleaner_id, scheduled_date DESC;