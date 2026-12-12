
USE vibe_dbms;

-- =========================================
-- 1. INSERT SAMPLE ADMINS
-- =========================================

INSERT INTO admins
(admin_id, username, full_name, password_hash, password_salt, is_active)
VALUES
(1, 'admin_riya', 'Riya Sharma',
 SHA2('DemoAdmin123',256), 'demo_salt_001', 1),
(2, 'admin_aarav', 'Aarav Mehta',
 SHA2('DemoAdmin456',256), 'demo_salt_002', 1);


-- =========================================
-- 2. INSERT SAMPLE CUSTOMERS
-- =========================================

INSERT INTO customers
(customer_id, full_name, email, phone, password_hash, password_salt, is_active)
VALUES
(1, 'Ananya Kapoor', 'ananya@example.com', '9876543210',
 SHA2('DemoUser123',256), 'salt_001', 1),

(2, 'Rahul Verma', 'rahul@example.com', '9876543211',
 SHA2('DemoUser456',256), 'salt_002', 1),

(3, 'Ishita Malhotra', 'ishita@example.com', '9876543212',
 SHA2('DemoUser789',256), 'salt_003', 1),

(4, 'Kabir Singh', 'kabir@example.com', '9876543213',
 SHA2('DemoUser321',256), 'salt_004', 1),

(5, 'Meera Joshi', 'meera@example.com', '9876543214',
 SHA2('DemoUser654',256), 'salt_005', 1);


-- =========================================
-- 3. INSERT SAMPLE BOOKINGS
-- =========================================

INSERT INTO bookings
(booking_id, booking_reference, customer_id, event_id,
 total_amount, booking_status)
VALUES
(1, 'VIBE2026001', 1, 1, 250.00, 'CONFIRMED'),
(2, 'VIBE2026002', 2, 2, 500.00, 'CONFIRMED'),
(3, 'VIBE2026003', 3, 3, 300.00, 'CONFIRMED'),
(4, 'VIBE2026004', 4, 1, 250.00, 'PENDING'),
(5, 'VIBE2026005', 5, 2, 500.00, 'CONFIRMED');


-- =========================================
-- 4. INSERT BOOKING SEATS
-- =========================================

INSERT INTO booking_seats
(booking_id, seat_id, ticket_price)
VALUES
(1, 1, 250.00),
(2, 2, 500.00),
(3, 3, 300.00),
(4, 4, 250.00),
(5, 5, 500.00);


-- =========================================
-- 5. INSERT SAMPLE PAYMENTS
-- =========================================

INSERT INTO payments
(payment_id, booking_id, payment_method, amount,
 payment_status, transaction_reference)
VALUES
(1, 1, 'UPI', 250.00, 'SUCCESS', 'TXN_VIBE_001'),
(2, 2, 'CARD', 500.00, 'SUCCESS', 'TXN_VIBE_002'),
(3, 3, 'UPI', 300.00, 'SUCCESS', 'TXN_VIBE_003'),
(4, 4, 'NET_BANKING', 250.00, 'FAILED', 'TXN_VIBE_004'),
(5, 5, 'CARD', 500.00, 'SUCCESS', 'TXN_VIBE_005');


-- =========================================
-- END OF SAMPLE DATA
-- =========================================
