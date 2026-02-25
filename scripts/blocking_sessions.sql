-- Blocking Sessions Detection
-- Identifies blocking sessions and what they are blocking

SELECT 
    s1.sid AS blocking_sid,
    s1.serial# AS blocking_serial,
    s1.username AS blocking_user,
    s1.status AS blocking_status,
    s1.sql_id AS blocking_sql_id,
    s1.machine AS blocking_machine,
    s2.sid AS blocked_sid,
    s2.serial# AS blocked_serial,
    s2.username AS blocked_user,
    s2.status AS blocked_status,
    s2.sql_id AS blocked_sql_id,
    s2.machine AS blocked_machine,
    s2.seconds_in_wait AS wait_time_seconds,
    s2.event AS wait_event
FROM 
    v$session s1,
    v$session s2
WHERE 
    s1.sid = s2.blocking_session
    AND s2.blocking_session IS NOT NULL
ORDER BY 
    s2.seconds_in_wait DESC;
