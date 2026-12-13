-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- UNION, INTERSECT and EXCEPT

USE vibe_dbms;

-- Use Case 19: Combine concert events and events with seats

SELECT event_id, event_name
FROM events
WHERE category = 'CONCERT'

UNION

SELECT e.event_id, e.event_name
FROM events e
INNER JOIN seats s
ON e.event_id = s.event_id;

-- Use Case 20: Display concerts with seats

SELECT event_id, event_name
FROM events
WHERE category = 'CONCERT'

INTERSECT

SELECT e.event_id, e.event_name
FROM events e
INNER JOIN seats s
ON e.event_id = s.event_id;

-- Use Case 21: Display concerts without seats

SELECT event_id, event_name
FROM events
WHERE category = 'CONCERT'

EXCEPT

SELECT e.event_id, e.event_name
FROM events e
INNER JOIN seats s
ON e.event_id = s.event_id;