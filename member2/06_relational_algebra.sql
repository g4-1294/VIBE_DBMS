-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- Relational Algebra Operations

USE vibe_dbms;

-- Use Case 22: Selection operation

SELECT *
FROM events
WHERE category = 'COMEDY';

-- Use Case 23: Projection operation

SELECT DISTINCT category
FROM events;

-- Use Case 24: Selection and projection

SELECT DISTINCT event_name, ticket_price
FROM events
WHERE ticket_price <= 400;