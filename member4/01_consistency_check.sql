USE vibe_dbms;

-- Test 1: Duplicate seat allocations
SELECT 'TEST 1: Duplicate Seats' AS Test;

SELECT seat_id, COUNT(*) AS booking_count
FROM booking_seats
GROUP BY seat_id
HAVING COUNT(*) > 1;

-- Test 2: Seat availability
SELECT 'TEST 2: Seat Availability' AS Test;

SELECT s.seat_id, s.seat_status, b.booking_id
FROM seats s
JOIN booking_seats bs ON s.seat_id = bs.seat_id
JOIN bookings b ON bs.booking_id = b.booking_id
WHERE b.booking_status IN ('PENDING','CONFIRMED')
AND NOT (s.seat_status <=> 'BOOKED');

-- Test 3: Event mismatch
SELECT 'TEST 3: Event Mismatch' AS Test;

SELECT b.booking_id, b.event_id AS booking_event,
s.seat_id, s.event_id AS seat_event
FROM bookings b
JOIN booking_seats bs ON b.booking_id = bs.booking_id
JOIN seats s ON bs.seat_id = s.seat_id
WHERE b.event_id <> s.event_id;

-- Test 4: Booking amount
SELECT 'TEST 4: Booking Amount' AS Test;

SELECT b.booking_id, b.total_amount,
COALESCE(SUM(bs.ticket_price),0) AS actual_amount
FROM bookings b
LEFT JOIN booking_seats bs ON b.booking_id = bs.booking_id
WHERE b.booking_status IN ('PENDING','CONFIRMED')
GROUP BY b.booking_id, b.total_amount
HAVING b.total_amount <> actual_amount;

-- Test 5: Payment consistency
SELECT 'TEST 5: Payment Consistency' AS Test;

SELECT b.booking_id, b.total_amount,
COALESCE(SUM(p.amount),0) AS paid_amount
FROM bookings b
LEFT JOIN payments p ON b.booking_id = p.booking_id
AND p.payment_status = 'SUCCESS'
WHERE b.booking_status = 'CONFIRMED'
GROUP BY b.booking_id, b.total_amount
HAVING b.total_amount <> paid_amount;
