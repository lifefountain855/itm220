/* see the difference of wages compared to the average */

SELECT concat(first_name,' ',last_name) as cleaner_name,
	ROUND(hourly_rate - (SELECT AVG(hourly_rate) from student_cleaner),2) as diff_wage
FROM student_cleaner
ORDER BY diff_wage DESC;

/* See if transactions match the type's typical rate, only returning those that have less or more than the expected */

SELECT transaction_id, transaction_type, amount,
	amount - (SELECT flat_price FROM job_item INNER JOIN service_type USING(service_id) WHERE job_id = t.job_id) as amount_diff,
	CASE WHEN recurring = 0 THEN 'Once' ELSE 'Recurring' END AS recurring
FROM transaction t
INNER JOIN payment_type p ON t.payment_type_id = p.type_id
WHERE 0 <> amount - (SELECT flat_price FROM job_item INNER JOIN service_type USING(service_id) WHERE job_id = t.job_id)
ORDER BY amount_diff DESC, amount DESC;