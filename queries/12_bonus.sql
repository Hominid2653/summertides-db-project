--Which artist performs the most?
SELECT TOP 1 artists.name, COUNT(*) AS performance_count
FROM artists
JOIN performances ON artists.id = performances.artist_id
GROUP BY artists.name
ORDER BY performance_count DESC;

--Which attendee spent the most money?
SELECT TOP 1 attendees.name, SUM(tickets.price) AS total_spent
FROM attendees
JOIN tickets ON attendees.id = tickets.attendee_id
GROUP BY attendees.name
ORDER BY total_spent DESC;

--Which festival day generated the highest ticket revenue?
SELECT TOP 1 festival_day, SUM(price) AS total_revenue
FROM tickets
GROUP BY festival_day
ORDER BY total_revenue DESC;

--Which sponsor contributed the most funding?
SELECT TOP 1 sponsors.name, SUM(sponsors.funding) AS total_funding
FROM sponsors
GROUP BY sponsors.name
ORDER BY total_funding DESC;

--Which ticket type was purchased the most?
SELECT TOP 1 ticket_type, COUNT(*) AS purchase_count
FROM tickets
GROUP BY ticket_type
ORDER BY purchase_count DESC;