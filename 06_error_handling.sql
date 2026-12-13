USE vibe_dbms;

-- ==========================================
-- MEMBER 3: ERROR HANDLING
-- Project: VIBE Event Booking System
-- ==========================================

-- Procedure to demonstrate error handling
-- NOT FOUND handler handles missing records

DROP PROCEDURE IF EXISTS check_event;

DELIMITER //

CREATE PROCEDURE check_event(IN p_event_id INT)
BEGIN
    DECLARE v_event_name VARCHAR(100);
    DECLARE v_not_found INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_not_found = 1;

    SELECT event_name
    INTO v_event_name
    FROM events
    WHERE event_id = p_event_id;

    IF v_not_found = 1 THEN
        SELECT 'Event not found' AS message;
    ELSE
        SELECT v_event_name AS event_name;
    END IF;

END //

DELIMITER ;


-- Execute procedure
CALL check_event(1);
CALL check_event(9999);


-- END OF MEMBER 3 ERROR HANDLING