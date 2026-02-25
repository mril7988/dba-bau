-- User Connections Count
-- Shows count of connections per database user

SELECT 
    username,
    status,
    COUNT(*) AS session_count,
    COUNT(DISTINCT machine) AS unique_machines,
    COUNT(DISTINCT program) AS unique_programs,
    MIN(logon_time) AS first_logon,
    MAX(logon_time) AS last_logon
FROM 
    v$session
WHERE 
    username IS NOT NULL
GROUP BY 
    username,
    status
ORDER BY 
    session_count DESC,
    username;
