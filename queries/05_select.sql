-- display all attendees
SELECT * FROM attendees;

-- display all artists
SELECT * FROM artists;

-- display all attendee names and email addresses
SELECT first_name, last_name, email FROM attendees;

-- display only unique cities where attendees come from.
SELECT DISTINCT city FROM attendees;

-- Rename columns using aliases.
SELECT first_name AS "First Name", last_name AS "Last Name", email AS "Email Address" FROM attendees;

--Retrieve all ticket types.
SELECT DISTINCT ticket_type FROM tickets;

-- Display all vendors.
SELECT * FROM vendors;

--Display all stages.
SELECT * FROM stages;