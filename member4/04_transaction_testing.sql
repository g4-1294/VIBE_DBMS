-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- Transaction Testing

USE vibe_dbms;

-- TEST 1: Successful booking and COMMIT

SELECT 'TEST 1: Successful booking' AS Test;

CALL m4_book_ticket(
    1, 1, 7,
    'M4-TXN-001',
    'UPI',
    'M4-PAY-001',
    TRUE
);

SET @test_booking_id = (
    SELECT booking_id
    FROM bookings
    WHERE booking_reference = 'M4-TXN-001'
);

SELECT * FROM bookings
WHERE booking_id = @test_booking_id;

SELECT * FROM booking_seats
WHERE booking_id = @test_booking_id;

SELECT * FROM payments
WHERE booking_id = @test_booking_id;

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 7;


-- TEST 2: Duplicate seat booking

SELECT 'TEST 2: Duplicate seat prevention' AS Test;

CALL m4_book_ticket(
    2, 1, 7,
    'M4-TXN-002',
    'CARD',
    'M4-PAY-002',
    TRUE
);

SELECT COUNT(*) AS duplicate_booking_records
FROM bookings
WHERE booking_reference = 'M4-TXN-002';


-- TEST 3: Failed payment and ROLLBACK

SELECT 'TEST 3: Failed payment rollback' AS Test;

CALL m4_book_ticket(
    1, 1, 10,
    'M4-TXN-003',
    'UPI',
    'M4-PAY-003',
    FALSE
);

SELECT COUNT(*) AS failed_booking_records
FROM bookings
WHERE booking_reference = 'M4-TXN-003';

SELECT COUNT(*) AS failed_payment_records
FROM payments
WHERE transaction_reference = 'M4-PAY-003';

SELECT COUNT(*) AS remaining_allocations
FROM booking_seats
WHERE seat_id = 10;

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 10;


-- TEST 4: Incorrect event-seat combination

SELECT 'TEST 4: Incorrect event seat' AS Test;

CALL m4_book_ticket(
    1, 1, 8,
    'M4-TXN-004',
    'UPI',
    'M4-PAY-004',
    TRUE
);


-- TEST 5: Invalid event

SELECT 'TEST 5: Invalid event' AS Test;

CALL m4_book_ticket(
    1, 99999, 7,
    'M4-TXN-005',
    'UPI',
    'M4-PAY-005',
    TRUE
);


-- TEST 6: Successful cancellation

SELECT 'TEST 6: Successful cancellation' AS Test;

CALL m4_cancel_booking(@test_booking_id);

SELECT booking_id, booking_reference, booking_status
FROM bookings
WHERE booking_id = @test_booking_id;

SELECT booking_id, amount, payment_status
FROM payments
WHERE booking_id = @test_booking_id;

SELECT COUNT(*) AS remaining_seat_allocations
FROM booking_seats
WHERE booking_id = @test_booking_id;

SELECT seat_id, seat_status
FROM seats
WHERE seat_id = 7;


-- TEST 7: Repeated cancellation

SELECT 'TEST 7: Reject repeated cancellation' AS Test;

CALL m4_cancel_booking(@test_booking_id);


-- TEST 8: Invalid booking cancellation

SELECT 'TEST 8: Invalid booking cancellation' AS Test;

CALL m4_cancel_booking(99999);

