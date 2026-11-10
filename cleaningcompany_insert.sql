USE 

-- 1. student_cleaner (AUTO_INCREMENT PK)
INSERT INTO student_cleaner (first_name, last_name, email, hourly_rate) VALUES
('Alex', 'Morgan', 'alex.m@byui.edu', 18.50),
('Jordan', 'Lee', 'jlee@byui.edu', 20.00),
('Taylor', 'Swift', 'tswift@byui.edu', 19.25);
('Jacob', 'Smith', 'jsmith@byui.edu', 18.80),
('Tyrus', 'Brunson', 'tbrun@byui.edu', 19.12);

-- 2. customer (AUTO_INCREMENT PK)
INSERT INTO customer (first_name, last_name, phone_number, address) VALUES
('John', 'Smith', '555-0192', '123 Maple St'),
('Sarah', 'Connor', '555-0143', '456 Oak Ave'),
('Jane', 'Jones', '892-2151', '100 S 1st W #200'),
('Lebron', 'James', '525-8992', '300 N 2nd E #501'),
('Michael', 'Scott', '285-0188', '789 Pine Rd #5'),
('Joseph', 'Gilligan', '846-5005', '643 Lunges Cir #152'),
('Michael', 'Gonzales', '625-2260', '397 Total St #3102');

-- 3. service_type (AUTO_INCREMENT PK)
INSERT INTO service_type (service_name, flat_price) VALUES
('Standard Cleaning Lite', 80.00),
('Standard Cleaning', 120.00),
('Deep Cleaning', 250.00),
('Deep Cleaning+', 280.00),
('Move-out Cleaning', 300.00);

-- 4. cleaning_job (References customer and student_cleaner)
INSERT INTO cleaning_job (customer_id, cleaner_id, scheduled_date) VALUES
(1, 1, '2026-10-10 09:00:00'),
(2, 2, '2026-10-12 13:00:00'),
(3, 3, '2026-10-15 10:30:00'),
(3, 1, '2026-10-18 08:30:00'),
(5, null, '2026-11-05 10:30:00'),
(2, 3, '2026-10-19 15:45:00');

-- 5. job_item (Composite PK, references cleaning_job and service_type)
INSERT INTO job_item (job_id, service_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 2),
(5, 3),
(6, 1);

-- 6. payment_type (AUTO_INCRIMENT PK)
INSERT INTO payment_type (transaction_type) VALUES
('Credit Card'),
('Debit Card'),
('Cash' ),
('Bank Transfer'),
('Venmo'),
('Apple Pay');

-- 7. transaction (AUTO_INCRIMENT PK, references cleaning_job and payment_type)
INSERT INTO transaction (job_id, payment_type_id, amount, recurring) VALUES
(1, 1, 120.00, 0),
(2, 2, 250.00, 1),
(3, 3, 300.00, 0),
(4, 6, 320.00, 0),
(5, 4, 98.55, 1),
(6, 5, 155.00, 0);