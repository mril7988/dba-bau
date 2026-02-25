-- Database Wait Events Analysis
-- Shows current wait events and their frequency

SELECT 
    event,
    wait_class,
    COUNT(*) AS session_count,
    ROUND(AVG(wait_time), 2) AS avg_wait_time_ms,
    ROUND(AVG(seconds_in_wait), 2) AS avg_seconds_in_wait,
    ROUND(SUM(seconds_in_wait), 2) AS total_seconds_in_wait
FROM 
    v$session
WHERE 
    wait_class != 'Idle'
    AND username IS NOT NULL
GROUP BY 
    event,
    wait_class
ORDER BY 
    session_count DESC,
    total_seconds_in_wait DESC;
