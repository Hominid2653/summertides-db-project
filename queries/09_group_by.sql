--How many attendees are registered?
SELECT COUNT(*) AS total_attendees
FROM attendees;

--What is the average ticket price?
SELECT AVG(price) AS average_ticket_price
FROM tickets;

--What is the highest and lowest ticket price?
SELECT MAX(price) AS highest_ticket_price, MIN(price) AS lowest_ticket_price
FROM tickets;

--How many attendees come from each city?
SELECT city, COUNT(*) AS attendee_count
FROM attendees
GROUP BY city;

--How many artists belong to each genre?
SELECT genre, COUNT(*) AS artist_count
FROM artists
GROUP BY genre;

--What is the total sales amount for each vendor?
SELECT vendor_id, SUM(tickets.price) AS total_sales
FROM tickets
GROUP BY vendor_id;

--Which festival day sold the most tickets?
SELECT TOP 1 festival_day, COUNT(*) AS ticket_count
FROM tickets
GROUP BY festival_day
ORDER BY ticket_count DESC;

--Display only vendors whose total sales exceed a chosen amount.
SELECT vendor_id, SUM(tickets.price) AS total_sales
FROM tickets
GROUP BY vendor_id
HAVING SUM(tickets.price) > 1000;