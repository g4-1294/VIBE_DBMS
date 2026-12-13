-- VIBE DBMS PROJECT
-- Member 2: Ishika Goyal
-- Customer Booking History Report

USE vibe_dbms; 

-- Use Case 25: Display customer booking history

DELIMITER $$

CREATE PROCEDURE m2_customer_booking_report(
    IN p_customer_id INT
)
BEGIN
    SELECT c.customer_id, c.full_name,
           b.booking_reference, e.event_name,
           b.total_amount, b.booking_status
    FROM customers c
    INNER JOIN bookings b
    ON c.customer_id = b.customer_id
    INNER JOIN events e
    ON b.event_id = e.event_id
    WHERE c.customer_id = p_customer_id;
END $$

DELIMITER ;
CALL m2_customer_booking_report(1);
CALL m2_customer_booking_report(4);