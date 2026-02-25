-- Active Sessions Monitoring
-- Shows all active sessions with their current status and activity

SELECT 
    s.sid,
    s.serial#,
    s.username,
    s.status,
    s.osuser,
    s.machine,
    s.program,
    s.module,
    s.sql_id,
    s.event,
    s.wait_class,
    s.seconds_in_wait,
    s.logon_time,
    s.last_call_et,
    p.spid AS os_process_id
FROM 
    v$session s
    LEFT JOIN v$process p ON s.paddr = p.addr
WHERE 
    s.status = 'ACTIVE'
    AND s.username IS NOT NULL
ORDER BY 
    s.last_call_et DESC;
