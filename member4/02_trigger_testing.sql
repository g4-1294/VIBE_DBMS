-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- Trigger Testing

USE vibe_dbms;

-- TEST 1: Invalid event price
SELECT 'TEST 1: Reject negative ticket price' AS Test;

START TRANSACTION;

INSERT INTO events
(event_name, category, venue, event_date,
event_time, ticket_price)
VALUES
('M4 Test Event', 'MOVIE', 'Test Hall',
'2027-12-20', '18:00:00', -100);

ROLLBACK;


-- TEST 2: Invalid price update
SELECT 'TEST 2: Reject invalid price update' AS Test;

START TRANSACTION;

UPDATE events
SET ticket_price = 0
WHERE event_id = 1;

ROLLBACK;


-- TEST 3: Valid event insertion
SELECT 'TEST 3: Accept valid event' AS Test;

START TRANSACTION;

INSERT INTO events
(event_name, category, venue, event_date,
event_time, ticket_price)
VALUES
('M4 Valid Event', 'CONCERT', 'Test Hall',
'2027-12-20', '18:00:00', 500);

SELECT event_name, ticket_price
FROM events
WHERE event_id = LAST_INSERT_ID();

ROLLBACK;


-- TEST 4: Booking for inactive event
SELECT 'TEST 4: Reject inactive event booking' AS Test;

START TRANSACTION;

UPDATE events
SET event_status = 'INACTIVE'
WHERE event_id = 1;

INSERT INTO bookings
(booking_reference, customer_id, event_id,
total_amount, booking_status)
VALUES
('M4-INACTIVE-TEST', 1, 1, 250, 'PENDING');

ROLLBACK;


-- TEST 5: Duplicate seat allocation
SELECT 'TEST 5: Reject duplicate seat' AS Test;

START TRANSACTION;

INSERT INTO booking_seats
(booking_id, seat_id, ticket_price)
VALUES (4, 1, 250);

ROLLBACK;


-- TEST 6: Incorrect event seat
SELECT 'TEST 6: Reject event-seat mismatch' AS Test;

START TRANSACTION;

INSERT INTO booking_seats
(booking_id, seat_id, ticket_price)
VALUES (1, 8, 500);

ROLLBACK;


-- TEST 7: Valid seat allocation
SELECT 'TEST 7: Accept valid seat allocation' AS Test;

START TRANSACTION;

INSERT INTO bookings
(booking_reference, customer_id, event_id,
total_amount, booking_status)
VALUES
('M4-VALID-TEST', 1, 1, 250, 'PENDING');

SET @m4_booking_id = LAST_INSERT_ID();

INSERT INTO booking_seats
(booking_id, seat_id, ticket_price)
VALUES (@m4_booking_id, 7, 250);

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 7;


-- TEST 8: Release allocated seat
SELECT 'TEST 8: Release allocated seat' AS Test;

DELETE FROM booking_seats
WHERE booking_id = @m4_booking_id
AND seat_id = 7;

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 7;

ROLLBACK;


-- Verify rollback
SELECT 'FINAL: Verify original seat status' AS Test;

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 7;

SELECT COUNT(*) AS remaining_test_bookings
FROM bookings
WHERE booking_reference = 'M4-VALID-TEST';
