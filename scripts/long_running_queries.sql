-- Long Running Queries Detection
-- Identifies queries running for extended periods

SELECT 
    s.sid,
    s.serial#,
    s.username,
    s.status,
    s.sql_id,
    s.machine,
    s.program,
    ROUND(s.last_call_et / 60, 2) AS running_minutes,
    s.event,
    s.wait_class,
    ROUND(s.seconds_in_wait, 2) AS wait_seconds,
    q.sql_text
FROM 
    v$session s
    LEFT JOIN v$sql q ON s.sql_id = q.sql_id AND s.sql_child_number = q.child_number
WHERE 
    s.status = 'ACTIVE'
    AND s.username IS NOT NULL
    AND s.last_call_et > 300  -- Running for more than 5 minutes
ORDER BY 
    s.last_call_et DESC;
