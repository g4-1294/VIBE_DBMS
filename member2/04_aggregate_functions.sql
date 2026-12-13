-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- Aggregate Functions, GROUP BY and HAVING

USE vibe_dbms;

-- Use Case 15: Display event price statistics

SELECT COUNT(*) AS total_events,
       AVG(ticket_price) AS average_price,
       MIN(ticket_price) AS lowest_price,
       MAX(ticket_price) AS highest_price
FROM events;

-- Use Case 16: Calculate total successful payments

SELECT SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'SUCCESS';

-- Use Case 17: Display category-wise event statistics

SELECT category,
       COUNT(*) AS total_events,
       AVG(ticket_price) AS average_price
FROM events
GROUP BY category;

-- Use Case 18: Display categories with multiple events

SELECT category,
       COUNT(*) AS total_events
FROM events
GROUP BY category
HAVING COUNT(*) > 1;