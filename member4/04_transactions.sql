-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- Booking and Cancellation Transactions

USE vibe_dbms;

DROP PROCEDURE IF EXISTS m4_book_ticket;
DROP PROCEDURE IF EXISTS m4_cancel_booking;

DELIMITER $$

-- PROCEDURE 1: Ticket booking transaction

CREATE PROCEDURE m4_book_ticket(
    IN p_customer_id INT,
    IN p_event_id INT,
    IN p_seat_id INT,
    IN p_booking_reference VARCHAR(30),
    IN p_payment_method VARCHAR(20),
    IN p_transaction_reference VARCHAR(60),
    IN p_payment_success BOOLEAN
)
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_booking_id INT;
    DECLARE v_event_status VARCHAR(20);
    DECLARE v_seat_event INT;
    DECLARE v_seat_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event or seat does not exist';
    END;

    START TRANSACTION;

    -- Lock event record
    SELECT ticket_price, event_status
    INTO v_price, v_event_status
    FROM events
    WHERE event_id = p_event_id
    FOR UPDATE;

    IF NOT (v_event_status <=> 'ACTIVE') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event is not active';
    END IF;

    -- Lock selected seat
    SELECT event_id, seat_status
    INTO v_seat_event, v_seat_status
    FROM seats
    WHERE seat_id = p_seat_id
    FOR UPDATE;

    IF v_seat_event <> p_event_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat belongs to another event';
    END IF;

    IF NOT (v_seat_status <=> 'AVAILABLE') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat is unavailable';
    END IF;

    -- Create pending booking
    INSERT INTO bookings (
        booking_reference,
        customer_id,
        event_id,
        total_amount,
        booking_status
    )
    VALUES (
        p_booking_reference,
        p_customer_id,
        p_event_id,
        v_price,
        'PENDING'
    );

    SET v_booking_id = LAST_INSERT_ID();

    -- Allocate seat
    INSERT INTO booking_seats (
        booking_id,
        seat_id,
        ticket_price
    )
    VALUES (
        v_booking_id,
        p_seat_id,
        v_price
    );

    -- Savepoint before payment
    SAVEPOINT before_payment;

    IF NOT (p_payment_success <=> TRUE) THEN

        ROLLBACK TO SAVEPOINT before_payment;

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment failed. Booking rolled back';

    END IF;

    -- Record successful simulated payment
    INSERT INTO payments (
        booking_id,
        payment_method,
        amount,
        payment_status,
        transaction_reference
    )
    VALUES (
        v_booking_id,
        p_payment_method,
        v_price,
        'SUCCESS',
        p_transaction_reference
    );

    -- Confirm booking
    UPDATE bookings
    SET booking_status = 'CONFIRMED'
    WHERE booking_id = v_booking_id;

    COMMIT;

    SELECT
        'Booking successful' AS message,
        v_booking_id AS booking_id,
        p_booking_reference AS booking_reference,
        v_price AS total_amount;

END$$


-- PROCEDURE 2: Booking cancellation transaction

CREATE PROCEDURE m4_cancel_booking(
    IN p_booking_id INT
)
BEGIN
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking does not exist';
    END;

    START TRANSACTION;

    -- Lock booking
    SELECT booking_status
    INTO v_status
    FROM bookings
    WHERE booking_id = p_booking_id
    FOR UPDATE;

    IF v_status IS NULL
       OR v_status = 'CANCELLED' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid or already cancelled booking';
    END IF;

    -- Mark booking cancelled
    UPDATE bookings
    SET booking_status = 'CANCELLED'
    WHERE booking_id = p_booking_id;

    -- Release allocated seats
    DELETE FROM booking_seats
    WHERE booking_id = p_booking_id;

    -- Record simulated refund
    UPDATE payments
    SET payment_status = 'REFUNDED'
    WHERE booking_id = p_booking_id
    AND payment_status = 'SUCCESS';

    COMMIT;

    SELECT
        'Booking cancelled successfully' AS message,
        p_booking_id AS booking_id;

END$$

DELIMITER ;
