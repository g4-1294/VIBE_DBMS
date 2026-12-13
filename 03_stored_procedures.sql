USE vibe_dbms;

-- ==========================================
-- MEMBER 3: STORED PROCEDURES
-- Project: VIBE Event Booking System
-- ==========================================


-- 1. IN PARAMETER
-- Display events belonging to a particular category

DROP PROCEDURE IF EXISTS get_events_by_category;

DELIMITER //

CREATE PROCEDURE get_events_by_category(
    IN p_category VARCHAR(20)
)
BEGIN
    SELECT
        event_name,
        category,
        venue,
        ticket_price
    FROM events
    WHERE category = p_category;
END //

DELIMITER ;


-- Execute IN procedure
CALL get_events_by_category('CONCERT');
CALL get_events_by_category('MOVIE');


-- 2. OUT PARAMETER
-- Display the total number of events

DROP PROCEDURE IF EXISTS get_total_events;

DELIMITER //

CREATE PROCEDURE get_total_events(
    OUT p_total INT
)
BEGIN
    SELECT COUNT(*)
    INTO p_total
    FROM events;
END //

DELIMITER ;


-- Execute OUT procedure
CALL get_total_events(@total);
SELECT @total AS total_events;


-- 3. INOUT PARAMETER
-- Increase the ticket price by a given amount

DROP PROCEDURE IF EXISTS increase_ticket_price;

DELIMITER //

CREATE PROCEDURE increase_ticket_price(
    INOUT p_price DECIMAL(10,2),
    IN p_increase DECIMAL(10,2)
)
BEGIN
    SET p_price = p_price + p_increase;
END //

DELIMITER ;


-- Execute INOUT procedure
SET @price = 500;

CALL increase_ticket_price(@price, 100);

SELECT @price AS updated_price;


-- END OF MEMBER 3 STORED PROCEDURES