USE vibe_dbms;

-- ==========================================
-- MEMBER 3: DCL (DATA CONTROL LANGUAGE)
-- Project: VIBE Event Booking System
-- ==========================================

-- 1. CREATE A USER
-- Run this only if the user does not already exist.

CREATE USER IF NOT EXISTS 'vibe_viewer'@'localhost'
IDENTIFIED BY 'VibeViewer123!';


-- 2. GRANT PERMISSION
-- Allow the user to view event records.

GRANT SELECT
ON vibe_dbms.events
TO 'vibe_viewer'@'localhost';


-- 3. CHECK PERMISSIONS

SHOW GRANTS FOR 'vibe_viewer'@'localhost';


-- 4. REVOKE PERMISSION
-- Remove the SELECT permission.

REVOKE SELECT
ON vibe_dbms.events
FROM 'vibe_viewer'@'localhost';


-- Check permissions again

SHOW GRANTS FOR 'vibe_viewer'@'localhost';


-- END OF MEMBER 3 DCL