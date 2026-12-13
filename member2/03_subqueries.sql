-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- Nested Queries and Subqueries

USE vibe_dbms;

-- Use Case 11: Display events priced above average

SELECT event_name, category, ticket_price
FROM events
WHERE ticket_price > (
    SELECT AVG(ticket_price)
    FROM events
);

-- Use Case 12: Display the most expensive events

SELECT event_name, category, ticket_price
FROM events
WHERE ticket_price = (
    SELECT MAX(ticket_price)
    FROM events
);

-- Use Case 13: Display events with confirmed bookings

SELECT event_id, event_name, category
FROM events
WHERE event_id IN (
    SELECT event_id
    FROM bookings
    WHERE booking_status = 'CONFIRMED'
);

-- Use Case 14: Display events without bookings

SELECT event_id, event_name, category
FROM events
WHERE event_id NOT IN (
    SELECT event_id
    FROM bookings
);