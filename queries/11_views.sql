--Display all attendees who purchased VIP tickets.
SELECT attendees.*
FROM attendees
JOIN tickets ON attendees.id = tickets.attendee_id
WHERE tickets.ticket_type = 'VIP';

--Display:Artist name,Stage,Performance date,Start time,End time
SELECT artists.name AS artist_name, stages.name AS stage_name, performances.performance_date, performances.start_time, performances.end_time
FROM performances
JOIN artists ON performances.artist_id = artists.id
JOIN stages ON performances.stage_id = stages.id;

--Display:Vendor name,Total sales,Average sale value,Number of transactions
SELECT vendors.name AS vendor_name, SUM(tickets.price) AS total_sales, AVG(tickets.price) AS average_sale_value, COUNT(*) AS number_of_transactions
FROM vendors
JOIN tickets ON vendors.id = tickets.vendor_id
GROUP BY vendors.name;
