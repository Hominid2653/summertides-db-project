--Categorise ticket prices as Budget, Standard, or VIP.
SELECT 
    ticket_id,
    price,
    CASE 
        WHEN price < 50 THEN 'Budget'
        WHEN price BETWEEN 50 AND 150 THEN 'Standard'
        ELSE 'VIP'
    END AS price_category
FROM tickets;

--Classify attendees as Youth, Adult, or Senior based on age.
SELECT 
    attendee_id,
    age,
    CASE 
        WHEN age < 18 THEN 'Youth'
        WHEN age BETWEEN 18 AND 64 THEN 'Adult'
        ELSE 'Senior'
    END AS age_group
FROM attendees;

--Categorise vendor ratings as Excellent, Good, or Needs Improvement.
SELECT 
    vendor_id,
    rating,
    CASE 
        WHEN rating >= 4.5 THEN 'Excellent'
        WHEN rating BETWEEN 3.0 AND 4.49 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS rating_category
FROM vendors;

--Label artists as Local or International based on country.
SELECT 
    artist_id,
    country,
    CASE 
        WHEN country = 'USA' THEN 'Local'
        ELSE 'International'
    END AS origin
FROM artists;