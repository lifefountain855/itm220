USE cleaning_company;

SELECT j.customer_id, cleaner_id, c.first_name as customer, s.first_name as cleaner, scheduled_date
FROM cleaning_job as j
INNER JOIN customer as c
USING(customer_id)
INNER JOIN student_cleaner as s
ON j.cleaner_id = s.student_cleaner_id
WHERE scheduled_date >= '2026-10-15 00:00:00'
ORDER BY scheduled_date DESC; 

-- 

SELECT job_id, service_id, scheduled_date, service_name, flat_price
FROM job_item
INNER JOIN cleaning_job as c
USING(job_id)
INNER JOIN service_type as s
USING(service_id)
WHERE flat_price >=150
ORDER BY flat_price ASC; 