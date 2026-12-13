-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- DDL, DML and DQL Operations

USE vibe_dbms;

-- Use Case 1: Create an event reporting table

CREATE TABLE member2_event_report (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(150) NOT NULL,
    category VARCHAR(20),
    ticket_price DECIMAL(10,2)
);

DESC member2_event_report;

-- Add venue information

ALTER TABLE member2_event_report
ADD venue VARCHAR(150);

DESC member2_event_report;

-- Remove the reporting table

DROP TABLE member2_event_report;

SHOW TABLES;


-- Use Case 2: Insert a new event

INSERT INTO events
(event_name, category, description, venue,
 event_date, event_time, ticket_price)
VALUES
('Member2 Comedy Night', 'COMEDY',
 'Live comedy performance', 'Hall B',
 '2026-12-29', '18:00:00', 400.00);

SET @member2_event_id = LAST_INSERT_ID();

SELECT * FROM events
WHERE event_id = @member2_event_id;

-- Update the ticket price

UPDATE events
SET ticket_price = 500.00
WHERE event_id = @member2_event_id;

SELECT * FROM events
WHERE event_id = @member2_event_id;

-- Delete the demonstration event

DELETE FROM events
WHERE event_id = @member2_event_id;

SELECT * FROM events;

-- Display all active events

SELECT event_name, category, venue,
       event_date, event_time, ticket_price
FROM events
WHERE event_status = 'ACTIVE';

-- Display concert events

SELECT event_name, venue, event_date, ticket_price
FROM events
WHERE category = 'CONCERT';

-- Display events within a price range

SELECT event_name, category, ticket_price
FROM events
WHERE ticket_price BETWEEN 200 AND 400;

-- Sort events by ticket price

SELECT event_name, category, ticket_price
FROM events
ORDER BY ticket_price ASC;