USE vibe_dbms;

-- MEMBER 3: INDEXING

-- Problem Statement:
-- Admin frequently searches events using event status and date.

-- 1. Create a composite secondary index
CREATE INDEX idx_event_status_date
ON events(event_status, event_date);

-- 2. Display indexes of events table
SHOW INDEX FROM events;

-- 3. Check query execution plan
EXPLAIN
SELECT *
FROM events
WHERE event_status = 'ACTIVE'
AND event_date = '2026-12-20';