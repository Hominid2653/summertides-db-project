--Display attendees together with their ticket information.
SELECT attendees.*, tickets.*
FROM attendees
JOIN tickets ON attendees.id = tickets.attendee_id;

--Show artists and the stages where they perform.
SELECT artists.*, stages.*
FROM artists
JOIN stages ON artists.stage_id = stages.id;

--Display every performance together with the artist name and stage name.
SELECT performances.*, artists.name AS artist_name, stages.name AS stage_name
FROM performances
JOIN artists ON performances.artist_id = artists.id
JOIN stages ON performances.stage_id = stages.id;

--List every vendor together with the attendees who purchased from them.
SELECT vendors.*, attendees.*
FROM vendors
JOIN tickets ON vendors.id = tickets.vendor_id
JOIN attendees ON tickets.attendee_id = attendees.id;

--Display sponsors alongside the stages they sponsor.
SELECT sponsors.*, stages.*
FROM sponsors
JOIN stages ON sponsors.stage_id = stages.id;

--Show artists who do not yet have a scheduled performance (if applicable).
SELECT artists.*
FROM artists
LEFT JOIN performances ON artists.id = performances.artist_id
WHERE performances.artist_id IS NULL;

--Retrieve all performances for a selected festival day.
SELECT * FROM performances WHERE festival_day = '2023-07-15';