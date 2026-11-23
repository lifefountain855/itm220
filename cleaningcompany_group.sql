/* Scenario: Finance wants a report of total 
revenue from one-time vs recurring payments 
and the payment methods used. */

SELECT 
	CASE WHEN recurring = 0 THEN 'Once'
	ELSE 'Recurring' END AS recurring,
    SUM(amount) as total,
    GROUP_CONCAT(DISTINCT transaction_type SEPARATOR ', ') as payment_types_used
FROM transaction t
INNER JOIN payment_type p on t.payment_type_id = p.type_id 
GROUP BY recurring;


/* Scenario The cleaners want to know how many jobs they have and their percent bonuses */

SELECT 
    concat(first_name,' ',last_name) as cleaner_name,
    count(job_id) as amount_of_jobs,
    CONCAT('$',ROUND(sum(flat_price) * 0.15)) as fifteen_percent_pay
from student_cleaner s
INNER JOIN cleaning_job j on j.cleaner_id = s.student_cleaner_id
LEFT JOIN job_item ji USING(job_id)
LEFT JOIN service_type st on ji.service_id = st.service_id
GROUP BY cleaner_id;