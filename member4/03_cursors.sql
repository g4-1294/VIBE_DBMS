-- VIBE DBMS PROJECT
-- Member 4: Anshika Attri
-- Cursors and NOT FOUND Handlers

USE vibe_dbms;

DROP PROCEDURE IF EXISTS m4_event_wise_report;
DROP PROCEDURE IF EXISTS m4_booking_report;

DELIMITER $$

-- PROCEDURE 1: Event-wise report

CREATE PROCEDURE m4_event_wise_report()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_event_id INT;
    DECLARE v_event_name VARCHAR(150);
    DECLARE v_category VARCHAR(20);
    DECLARE v_total_seats INT;
    DECLARE v_booked_seats INT;
    DECLARE v_bookings INT;
    DECLARE v_revenue DECIMAL(15,2);

    DECLARE event_cursor CURSOR FOR
        SELECT event_id, event_name, category
        FROM events
        ORDER BY event_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    DROP TEMPORARY TABLE IF EXISTS m4_event_report;

    CREATE TEMPORARY TABLE m4_event_report (
        event_id INT,
        event_name VARCHAR(150),
        category VARCHAR(20),
        total_seats INT,
        booked_seats INT,
        confirmed_bookings INT,
        revenue DECIMAL(15,2)
    );

    OPEN event_cursor;

    event_loop: LOOP

        FETCH event_cursor
        INTO v_event_id, v_event_name, v_category;

        IF done = 1 THEN
            LEAVE event_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_total_seats
        FROM seats
        WHERE event_id = v_event_id;

        SELECT COUNT(*)
        INTO v_booked_seats
        FROM seats
        WHERE event_id = v_event_id
        AND seat_status = 'BOOKED';

        SELECT COUNT(*)
        INTO v_bookings
        FROM bookings
        WHERE event_id = v_event_id
        AND booking_status = 'CONFIRMED';

        SELECT COALESCE(SUM(p.amount), 0)
        INTO v_revenue
        FROM payments p
        JOIN bookings b
        ON p.booking_id = b.booking_id
        WHERE b.event_id = v_event_id
        AND b.booking_status = 'CONFIRMED'
        AND p.payment_status = 'SUCCESS';

        INSERT INTO m4_event_report
        VALUES (
            v_event_id,
            v_event_name,
            v_category,
            v_total_seats,
            v_booked_seats,
            v_bookings,
            v_revenue
        );

    END LOOP;

    CLOSE event_cursor;

    SELECT * FROM m4_event_report
    ORDER BY event_id;

    DROP TEMPORARY TABLE m4_event_report;

END$$


-- PROCEDURE 2: Booking report for a selected event

CREATE PROCEDURE m4_booking_report(IN p_event_id INT)
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_booking_id INT;
    DECLARE v_reference VARCHAR(30);
    DECLARE v_customer_id INT;
    DECLARE v_amount DECIMAL(10,2);
    DECLARE v_status VARCHAR(20);
    DECLARE v_seats INT;
    DECLARE v_paid DECIMAL(15,2);

    DECLARE booking_cursor CURSOR FOR
        SELECT booking_id,
               booking_reference,
               customer_id,
               total_amount,
               booking_status
        FROM bookings
        WHERE event_id = p_event_id
        ORDER BY booking_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    IF NOT EXISTS (
        SELECT 1 FROM events
        WHERE event_id = p_event_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event does not exist';
    END IF;

    DROP TEMPORARY TABLE IF EXISTS m4_booking_details;

    CREATE TEMPORARY TABLE m4_booking_details (
        booking_id INT,
        booking_reference VARCHAR(30),
        customer_id INT,
        total_amount DECIMAL(10,2),
        booking_status VARCHAR(20),
        allocated_seats INT,
        paid_amount DECIMAL(15,2)
    );

    OPEN booking_cursor;

    booking_loop: LOOP

        FETCH booking_cursor
        INTO v_booking_id,
             v_reference,
             v_customer_id,
             v_amount,
             v_status;

        IF done = 1 THEN
            LEAVE booking_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_seats
        FROM booking_seats
        WHERE booking_id = v_booking_id;

        SELECT COALESCE(SUM(amount), 0)
        INTO v_paid
        FROM payments
        WHERE booking_id = v_booking_id
        AND payment_status = 'SUCCESS';

        INSERT INTO m4_booking_details
        VALUES (
            v_booking_id,
            v_reference,
            v_customer_id,
            v_amount,
            v_status,
            v_seats,
            v_paid
        );

    END LOOP;

    CLOSE booking_cursor;

    SELECT * FROM m4_booking_details
    ORDER BY booking_id;

    DROP TEMPORARY TABLE m4_booking_details;

END$$

DELIMITER ;
