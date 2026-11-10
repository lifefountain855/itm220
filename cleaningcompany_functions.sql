-- 1
SELECT UPPER(CONCAT(first_name,' ',last_name)) as cleaner_name, 
    SUBSTRING_INDEX(email, '@',1) as byui_email,
    ROUND(hourly_rate) as rounded_hourly_rate
FROM student_cleaner
WHERE CEIL(hourly_rate) >= 20
ORDER BY last_name;

-- 2
SELECT job_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    CONCAT(l.first_name, ' ', l.last_name) AS cleaner_name,
    DATEDIFF(CURDATE(),scheduled_date)*-1 AS days_left,
    scheduled_date
FROM cleaning_job AS j
INNER JOIN customer AS c
USING(customer_id)
INNER JOIN student_cleaner AS l
ON j.cleaner_id = l.student_cleaner_id
ORDER BY DATEDIFF(curdate(),scheduled_date)*-1 DESC;