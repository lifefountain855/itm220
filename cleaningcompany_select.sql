-- 1. student_cleaner (AUTO_INCREMENT PK)
SELECT last_name, hourly_rate FROM student_cleaner ORDER BY last_name;

-- 2. customer (AUTO_INCREMENT PK)
SELECT first_name, last_name, phone_number FROM customer ORDER BY last_name;

-- 3. service_type (AUTO_INCREMENT PK)
SELECT service_name, flat_price FROM service_type ORDER BY flat_price ASC;

-- 4. cleaning_job (References customer and student_cleaner)
SELECT cleaner_id, scheduled_date FROM cleaning_job ORDER BY scheduled_date DESC;

-- 5. job_item (Composite PK, references cleaning_job and service_type)
SELECT job_id, service_id FROM job_item ORDER BY job_id;

-- 6. payment_type (AUTO_INCRIMENT PK)
SELECT transaction_type FROM payment_type ORDER BY transaction_type;

-- 7. transaction (AUTO_INCRIMENT PK, references cleaning_job and payment_type)
SELECT job_id, amount FROM transaction ORDER BY amount DESC;



SELECT first_name, last_name, phone_number
FROM customer
WHERE phone_number LIKE '555%'
ORDER BY last_name;

SELECT cleaner_id, scheduled_date
FROM cleaning_job
WHERE scheduled_date > '2026-10-13'
ORDER BY scheduled_date ASC;