/* Uses a CTE to calculate transaction differences, and gives cleaners tips automatically. This is useful to track potentially unpaid services, and give cleaners their tips. */
WITH prices as (
	SELECT *, amount - flat_price as expect FROM transaction
    INNER JOIN job_item USING(job_id)
    INNER JOIN cleaning_job USING(job_id)
    INNER JOIN service_type USING(service_id)
    INNER JOIN student_cleaner on student_cleaner_id = cleaner_id
)
SELECT transaction_id, transaction_type, amount,
	(select expect from prices WHERE job_id = t.job_id) as amount_diff,
    CASE WHEN (select expect from prices WHERE job_id = t.job_id) > 0
		THEN ROUND((select expect from prices WHERE job_id = t.job_id)*0.25) 
        ELSE 0 END AS cleaner_tip,
	CASE WHEN recurring = 0 
		THEN 'Once' ELSE 'Recurring' END AS recurring
FROM transaction t
INNER JOIN payment_type p ON t.payment_type_id = p.type_id
WHERE 0 <> (select expect from prices WHERE job_id = t.job_id)
ORDER BY amount_diff DESC, amount DESC;


/* Summary job VIEW. Summarizes jobs into one table for easy data access and reports. */
CREATE VIEW job_summary AS
SELECT 
    cj.job_id,
    cj.scheduled_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.address AS service_address,
    COALESCE(CONCAT(sc.first_name, ' ', sc.last_name), 'UNASSIGNED') AS cleaner_name,
    st.service_name,
    st.flat_price AS base_price,
    t.amount AS amount_paid,
    pt.transaction_type AS payment_type,
    CASE WHEN t.recurring = 1 THEN 'Recurring' ELSE 'Once' END AS recurring
FROM cleaning_job cj
JOIN customer c 
    ON cj.customer_id = c.customer_id
LEFT JOIN student_cleaner sc 
    ON cj.cleaner_id = sc.student_cleaner_id
JOIN job_item ji 
    ON cj.job_id = ji.job_id
JOIN service_type st 
    ON ji.service_id = st.service_id
LEFT JOIN transaction t 
    ON cj.job_id = t.job_id
LEFT JOIN payment_type pt 
    ON t.payment_type_id = pt.type_id;

SELECT * FROM job_summary WHERE cleaner_name = 'UNASSIGNED' OR amount_paid IS NULL;