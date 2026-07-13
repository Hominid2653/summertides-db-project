-- Display attendees alphabetically.
SELECT * FROM attendees ORDER BY last_name, first_name;

--Show artists ordered by genre.
SELECT * FROM artists ORDER BY genre;

--List vendors from highest to lowest rating.
SELECT * FROM vendors ORDER BY rating DESC;

--Display the five most expensive ticket purchases.
SELECT TOP 5 * FROM tickets ORDER BY price DESC;

--Show the first ten attendees registered.
SELECT TOP 10 * FROM attendees ORDER BY registration_date ASC;

--Display the latest ticket purchases.
SELECT * FROM tickets ORDER BY purchase_date DESC;

--Retrieve only the top three highest-rated vendors.
SELECT TOP 3 * FROM vendors ORDER BY rating DESC;