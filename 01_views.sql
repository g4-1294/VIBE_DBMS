USE vibe_dbms;

-- MEMBER 3: VIEWS

-- Problem Statement:
-- Admin wants to view active events with selected details.

-- 1. Create a view
CREATE OR REPLACE VIEW active_events AS
SELECT
    event_name,
    category,
    venue,
    ticket_price
FROM events
WHERE event_status = 'ACTIVE';

-- 2. Display all active events
SELECT * FROM active_events;

-- 3. Display view structure
DESCRIBE active_events;

-- 4. Display view definition
SHOW CREATE VIEW active_events;

-- 5. Modify existing view to include event_date
CREATE OR REPLACE VIEW active_events AS
SELECT
    event_name,
    category,
    venue,
    ticket_price,
    event_date
FROM events
WHERE event_status = 'ACTIVE';

-- 6. Display updated view
SELECT * FROM active_events;