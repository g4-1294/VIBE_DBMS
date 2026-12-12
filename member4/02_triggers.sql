-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- Database Triggers

USE vibe_dbms;

DELIMITER $$

-- TRIGGER 1: Validate new event ticket price

CREATE TRIGGER m4_before_event_insert
BEFORE INSERT ON events
FOR EACH ROW
BEGIN
    IF NEW.ticket_price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ticket price must be greater than zero';
    END IF;
END$$


-- TRIGGER 2: Validate updated event ticket price

CREATE TRIGGER m4_before_event_update
BEFORE UPDATE ON events
FOR EACH ROW
BEGIN
    IF NEW.ticket_price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ticket price must be greater than zero';
    END IF;
END$$


-- TRIGGER 3: Prevent booking for inactive events

CREATE TRIGGER m4_before_booking_insert
BEFORE INSERT ON bookings
FOR EACH ROW
BEGIN
    DECLARE v_event_status VARCHAR(20);

    SELECT event_status
    INTO v_event_status
    FROM events
    WHERE event_id = NEW.event_id
    FOR UPDATE;

    IF v_event_status IS NULL
       OR v_event_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking requires an active event';
    END IF;
END$$


-- TRIGGER 4: Validate seat allocation

CREATE TRIGGER m4_before_booking_seat_insert
BEFORE INSERT ON booking_seats
FOR EACH ROW
BEGIN
    DECLARE v_booking_event INT;
    DECLARE v_booking_status VARCHAR(20);
    DECLARE v_seat_event INT;
    DECLARE v_seat_status VARCHAR(20);
    DECLARE v_count INT DEFAULT 0;

    SELECT event_id, booking_status
    INTO v_booking_event, v_booking_status
    FROM bookings
    WHERE booking_id = NEW.booking_id
    FOR UPDATE;

    SELECT event_id, seat_status
    INTO v_seat_event, v_seat_status
    FROM seats
    WHERE seat_id = NEW.seat_id
    FOR UPDATE;

    IF v_booking_event IS NULL
       OR v_seat_event IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid booking or seat';
    END IF;

    IF v_booking_status IS NULL
       OR v_booking_status = 'CANCELLED' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid booking status';
    END IF;

    IF v_booking_event <> v_seat_event THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat does not belong to the booked event';
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM booking_seats
    WHERE seat_id = NEW.seat_id;

    IF v_count > 0
       OR NOT (v_seat_status <=> 'AVAILABLE') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat is already booked or unavailable';
    END IF;
END$$


-- TRIGGER 5: Release seat after allocation removal

CREATE TRIGGER m4_after_booking_seat_delete
AFTER DELETE ON booking_seats
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM booking_seats
        WHERE seat_id = OLD.seat_id
    ) THEN
        UPDATE seats
        SET seat_status = 'AVAILABLE'
        WHERE seat_id = OLD.seat_id;
    END IF;
END$$

DELIMITER ;

SHOW TRIGGERS;

