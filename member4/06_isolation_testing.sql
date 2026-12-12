-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- Isolation and Concurrent Booking Testing
-- Execute sections separately in two MySQL connections.
-- Use fresh booking and payment references when repeating.

-- TERMINAL A: Start transaction

USE vibe_dbms;

START TRANSACTION;

SELECT event_id FROM events
WHERE event_id = 1 FOR UPDATE;

SELECT seat_id, seat_status FROM seats
WHERE seat_id = 13 FOR UPDATE;

INSERT INTO bookings
(booking_reference, customer_id, event_id,
total_amount, booking_status)
VALUES ('M4-ISO-001', 1, 1, 250, 'PENDING');

SET @iso_booking_id = LAST_INSERT_ID();

INSERT INTO booking_seats
(booking_id, seat_id, ticket_price)
VALUES (@iso_booking_id, 13, 250);

-- TERMINAL B: Attempt competing booking

USE vibe_dbms;

SET SESSION innodb_lock_wait_timeout = 300;

CALL m4_book_ticket(
    2, 1, 13,
    'M4-ISO-002',
    'CARD',
    'M4-ISO-PAY-002',
    TRUE
);

-- TERMINAL A: Complete first booking

INSERT INTO payments
(booking_id, payment_method, amount,
payment_status, transaction_reference)
VALUES
(@iso_booking_id, 'UPI', 250,
'SUCCESS', 'M4-ISO-PAY-001');

UPDATE bookings
SET booking_status = 'CONFIRMED'
WHERE booking_id = @iso_booking_id;

COMMIT;

-- FINAL VERIFICATION

SELECT booking_id, booking_reference, booking_status
FROM bookings
WHERE booking_reference IN
('M4-ISO-001', 'M4-ISO-002');

SELECT COUNT(*) AS total_seat_allocations
FROM booking_seats
WHERE seat_id = 13;

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 13;

SELECT transaction_reference, payment_status
FROM payments
WHERE transaction_reference IN
('M4-ISO-PAY-001', 'M4-ISO-PAY-002');

-- ACTUAL RESULTS
-- First booking ID: 12
-- First booking: CONFIRMED
-- Second booking: Rejected with ERROR 1644
-- Total seat allocations: 1
-- Seat status: BOOKED
-- First payment: SUCCESS
-- Second payment: No record
-- Lock wait duration was not independently recorded.

-- CLEANUP

SET @cleanup_booking_id = (
    SELECT booking_id FROM bookings
    WHERE booking_reference = 'M4-ISO-001'
);

CALL m4_cancel_booking(@cleanup_booking_id);

-- VERIFIED CLEANUP RESULTS
-- Booking: CANCELLED
-- Payment: REFUNDED
-- Seat: AVAILABLE
-- Remaining allocations: 0

