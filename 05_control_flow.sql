USE vibe_dbms;

-- ==========================================
-- MEMBER 3: CONTROL FLOW
-- Project: VIBE Event Booking System
-- ==========================================


-- 1. IF - ELSE
-- Check whether ticket price is affordable

DROP PROCEDURE IF EXISTS check_ticket_price;

DELIMITER //

CREATE PROCEDURE check_ticket_price(IN p_price DECIMAL(10,2))
BEGIN
    IF p_price <= 500 THEN
        SELECT 'Affordable' AS result;
    ELSE
        SELECT 'Expensive' AS result;
    END IF;
END //


-- 2. CASE
-- Display category message

DROP PROCEDURE IF EXISTS check_event_category;

CREATE PROCEDURE check_event_category(IN p_category VARCHAR(20))
BEGIN
    CASE p_category
        WHEN 'CONCERT' THEN
            SELECT 'Music Event' AS result;
        WHEN 'MOVIE' THEN
            SELECT 'Movie Event' AS result;
        WHEN 'COMEDY' THEN
            SELECT 'Comedy Event' AS result;
        ELSE
            SELECT 'Other Event' AS result;
    END CASE;
END //


-- 3. WHILE LOOP
-- Display numbers from 1 to 5

DROP PROCEDURE IF EXISTS print_numbers;

CREATE PROCEDURE print_numbers()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 5 DO
        SELECT i AS number;
        SET i = i + 1;
    END WHILE;
END //


-- 4. REPEAT LOOP
-- Add 100 for 6 months

DROP PROCEDURE IF EXISTS total_savings;

CREATE PROCEDURE total_savings()
BEGIN
    DECLARE months INT DEFAULT 1;
    DECLARE total INT DEFAULT 0;

    REPEAT
        SET total = total + 100;
        SET months = months + 1;
    UNTIL months > 6
    END REPEAT;

    SELECT total AS total_savings;
END //


-- 5. LOOP
-- Display numbers from 1 to 5

DROP PROCEDURE IF EXISTS loop_numbers;

CREATE PROCEDURE loop_numbers()
BEGIN
    DECLARE i INT DEFAULT 1;

    number_loop: LOOP
        IF i > 5 THEN
            LEAVE number_loop;
        END IF;

        SELECT i AS number;
        SET i = i + 1;
    END LOOP;
END //

DELIMITER ;


-- Execute procedures
CALL check_ticket_price(400);
CALL check_event_category('CONCERT');
CALL print_numbers();
CALL total_savings();
CALL loop_numbers();


-- END OF MEMBER 3 CONTROL FLOW