-- This query gets all of the scheduled dates of jobs for all of the cleaners, and if they do not have assigned jobs, it still adds that row with a NULL for the date.
SELECT CONCAT(first_name,' ',last_name) as cleaner_name, hourly_rate, scheduled_date
FROM student_cleaner as c
LEFT JOIN cleaning_job as j
ON j.cleaner_id = c.student_cleaner_id
ORDER BY cleaner_name, scheduled_date DESC;


/* This Query selects all customers regardless if they have any jobs, and their jobs regardless if they have a cleaner assigned or not. */
SELECT CONCAT(c.first_name,' ',c.last_name) as customer_name, 
	address,
    j.scheduled_date, 
    cl.first_name as cleaner_name
FROM customer as c
LEFT JOIN cleaning_job as j
USING(customer_id)
LEFT JOIN student_cleaner as cl
ON j.cleaner_id = cl.student_cleaner_id
ORDER BY customer_id, scheduled_date DESC;