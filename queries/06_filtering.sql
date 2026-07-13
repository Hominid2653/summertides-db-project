--Show attendees older than 25.
SELECT * FROM attendees WHERE age > 25;

--Find attendees from Nairobi.
SELECT * FROM attendees WHERE city = 'Nairobi';

--Display VIP tickets only.
SELECT * FROM tickets WHERE ticket_type = 'VIP';

--Show tickets costing more than 5,000.
SELECT * FROM tickets WHERE price > 5000;

--Find artists from Kenya.
SELECT * FROM artists WHERE country = 'Kenya';

--Display vendors with ratings above 4.
SELECT * FROM vendors WHERE rating > 4;

--Find attendees whose names start with "A".
SELECT * FROM attendees WHERE first_name LIKE 'A%';

--Display performances happening between 6:00 PM and 10:00 PM.
SELECT * FROM performances WHERE start_time >= '18:00:00' AND end_time <= '22:00:00';

--Show tickets purchased on a specific date.
SELECT * FROM tickets WHERE purchase_date = '2024-06-01';

--Find attendees whose phone numbers are missing.
SELECT * FROM attendees WHERE phone_number IS NULL;