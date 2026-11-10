CREATE TABLE student_cleaner (
  student_cleaner_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(45),
  last_name VARCHAR(45),
  email VARCHAR(45),
  hourly_rate DECIMAL(5,2)
);

CREATE TABLE customer (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(45),
  last_name VARCHAR(45),
  phone_number VARCHAR(45),
  address VARCHAR(45)
);

CREATE TABLE service_type (
  service_id INT AUTO_INCREMENT PRIMARY KEY,
  service_name VARCHAR(45),
  flat_price DECIMAL(6,2)
);

CREATE TABLE cleaning_job (
  job_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  cleaner_id INT,
  scheduled_date DATETIME,
  FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
  FOREIGN KEY (cleaner_id) REFERENCES student_cleaner(student_cleaner_id)
);

CREATE TABLE job_item (
  job_id INT,
  service_id INT,
  PRIMARY KEY (job_id, service_id),
  FOREIGN KEY (job_id) REFERENCES cleaning_job(job_id),
  FOREIGN KEY (service_id) REFERENCES service_type(service_id)
);

CREATE TABLE payment_type (
  type_id INT AUTO_INCREMENT PRIMARY KEY,
  transaction_type VARCHAR(45)
);

CREATE TABLE transaction (
  transaction_id INT AUTO_INCREMENT PRIMARY KEY,
  job_id INT,
  payment_type_id INT,
  amount DECIMAL(5,2),
  recurring TINYINT,
  FOREIGN KEY (payment_type_id) REFERENCES payment_type(type_id),
  FOREIGN KEY (job_id) REFERENCES cleaning_job(job_id)
);