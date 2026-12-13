USE vibe_dbms;

-- ==========================================
-- MEMBER 3: STORED FUNCTIONS
-- Project: VIBE Event Booking System
-- ==========================================

-- Function to calculate final ticket price
-- after adding 18% for demonstration

DROP FUNCTION IF EXISTS calculate_gst;

DELIMITER //

CREATE FUNCTION calculate_gst(
    price DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE final_price DECIMAL(10,2);

    SET final_price = price + (price * 18 / 100);

    RETURN final_price;
END //

DELIMITER ;


-- Execute the function
SELECT calculate_gst(500) AS final_price;


-- END OF MEMBER 3 STORED FUNCTIONS