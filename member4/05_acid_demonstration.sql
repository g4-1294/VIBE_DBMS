-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- ACID Properties Demonstration

USE vibe_dbms;

-- ATOMICITY

SELECT 'ACID 1: Atomicity' AS Test;

CALL m4_book_ticket(
    1, 1, 10,
    'M4-ACID-FAIL',
    'UPI',
    'M4-ACID-PAY-FAIL',
    FALSE
);

SELECT COUNT(*) AS remaining_bookings
FROM bookings
WHERE booking_reference = 'M4-ACID-FAIL';

SELECT COUNT(*) AS remaining_payments
FROM payments
WHERE transaction_reference = 'M4-ACID-PAY-FAIL';

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 10;


-- CONSISTENCY

SELECT 'ACID 2: Consistency' AS Test;

START TRANSACTION;

UPDATE events
SET ticket_price = -500
WHERE event_id = 1;

ROLLBACK;

SELECT event_id, event_name, ticket_price
FROM events
WHERE event_id = 1;


-- SAVEPOINT DEMONSTRATION

SELECT 'ACID 3: Partial rollback using SAVEPOINT' AS Test;

START TRANSACTION;

UPDATE events
SET ticket_price = 300
WHERE event_id = 1;

SAVEPOINT valid_price;

UPDATE events
SET ticket_price = 400
WHERE event_id = 1;

SELECT ticket_price AS before_savepoint_rollback
FROM events
WHERE event_id = 1;

ROLLBACK TO SAVEPOINT valid_price;

SELECT ticket_price AS after_savepoint_rollback
FROM events
WHERE event_id = 1;

ROLLBACK;

SELECT ticket_price AS original_price_restored
FROM events
WHERE event_id = 1;


-- DURABILITY

SELECT 'ACID 4: Committed booking persistence' AS Test;

SELECT booking_id, booking_reference, booking_status
FROM bookings
WHERE booking_reference = 'M4-TXN-001';

SELECT transaction_reference, amount, payment_status
FROM payments
WHERE transaction_reference = 'M4-PAY-001';


-- Verify storage engine

SELECT TABLE_NAME, ENGINE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'vibe_dbms'
AND TABLE_NAME IN (
    'events',
    'bookings',
    'booking_seats',
    'seats',
    'payments'
);
