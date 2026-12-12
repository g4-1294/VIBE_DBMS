
USE vibe_dbms;

DELIMITER $$

CREATE PROCEDURE add_event(
    IN p_event_name VARCHAR(150),
    IN p_category VARCHAR(20),
    IN p_description TEXT,
    IN p_venue VARCHAR(150),
    IN p_event_date DATE,
    IN p_event_time TIME,
    IN p_ticket_price DECIMAL(10,2),
    IN p_admin_id INT
)
BEGIN

    INSERT INTO events (
        event_name,
        category,
        description,
        venue,
        event_date,
        event_time,
        ticket_price,
        created_by_admin_id
    )
    VALUES (
        p_event_name,
        p_category,
        p_description,
        p_venue,
        p_event_date,
        p_event_time,
        p_ticket_price,
        p_admin_id
    );

    SELECT LAST_INSERT_ID() AS new_event_id;

END $$

DELIMITER ;
