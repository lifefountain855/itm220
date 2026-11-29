/* This query gets the rolling average and sum of all jobs cost, the last being the total average and total sum. */
SELECT job_id, scheduled_date,
	AVG(amount) OVER(ORDER BY amount) as rolling_avg,
	SUM(amount) OVER(ORDER BY amount) as rolling_sum
FROM transaction t
INNER JOIN cleaning_job
USING(job_id);


/* This query uses CTE's to make a simpler final table. It gets the rolling average, job cost, profit, margin % and rolling average margin % */

WITH cleaner_wages as (
    SELECT job_id, hourly_rate, hourly_rate*2 as job_rate
    FROM cleaning_job c
    INNER JOIN student_cleaner s ON s.student_cleaner_id = c.cleaner_id
),
margins as (
SELECT job_id, scheduled_date,
	amount,
    amount-cw.job_rate as profit,
    CONCAT(ROUND((amount-cw.job_rate)/amount*100),'%') as margin
    FROM transaction t
	INNER JOIN cleaning_job
	USING(job_id)
	INNER JOIN cleaner_wages cw
	USING(job_id)
)
SELECT m.job_id, m.scheduled_date, amount,
	ROUND(AVG(amount) OVER(ORDER BY scheduled_date, job_id),2) as rolling_avg_amt,
    job_rate, profit, margin,
    CONCAT(ROUND(AVG(margin) OVER(ORDER BY scheduled_date, job_id)),'%') as rolling_avg_profit_margin
FROM cleaning_job
INNER JOIN cleaner_wages cw
USING(job_id)
INNER JOIN margins m
USING(job_id);