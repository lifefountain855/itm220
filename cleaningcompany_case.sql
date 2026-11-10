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

-- This query grabs all the jobs, and the customer names, and returns if the date is passed, future, or today. 
SELECT j.*, 
	CONCAT(first_name,' ',last_name) as customer_name,
    CASE WHEN CURDATE() > scheduled_date THEN 'Date Passed'
		 WHEN CURDATE() < scheduled_date THEN 'Date Future'
         ELSE 'Today' END AS when_date
FROM cleaning_job as j
INNER JOIN customer as c
USING(customer_id)
ORDER BY scheduled_date;