-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- INNER, LEFT, RIGHT and FULL OUTER JOIN

USE vibe_dbms;

-- Use Case 7: Display event and seat details

SELECT e.event_name, e.category,
       s.row_label, s.seat_number,
       e.ticket_price
FROM events e
INNER JOIN seats s
ON e.event_id = s.event_id
ORDER BY e.event_id, s.row_label, s.seat_number;

-- Use Case 8: Display all events with booking details

SELECT e.event_id, e.event_name,
       b.booking_id, b.booking_status
FROM events e
LEFT JOIN bookings b
ON e.event_id = b.event_id
ORDER BY e.event_id;

-- Use Case 9: Display administrators and their events

SELECT a.admin_id, a.full_name,
       e.event_id, e.event_name
FROM events e
RIGHT JOIN admins a
ON e.created_by_admin_id = a.admin_id;

-- Use Case 10: Full outer join equivalent

SELECT a.admin_id, a.full_name,
       e.event_id, e.event_name
FROM admins a
LEFT JOIN events e
ON a.admin_id = e.created_by_admin_id

UNION ALL

SELECT a.admin_id, a.full_name,
       e.event_id, e.event_name
FROM admins a
RIGHT JOIN events e
ON a.admin_id = e.created_by_admin_id
WHERE a.admin_id IS NULL;