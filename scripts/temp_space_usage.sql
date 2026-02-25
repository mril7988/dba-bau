-- Temporary Tablespace Usage
-- Monitors temporary space usage by session

SELECT 
    s.sid,
    s.serial#,
    s.username,
    s.osuser,
    s.program,
    s.sql_id,
    t.tablespace AS temp_tablespace,
    ROUND(t.blocks * 8192 / 1024 / 1024, 2) AS temp_mb_used,
    t.segtype AS segment_type
FROM 
    v$session s,
    v$tempseg_usage t
WHERE 
    s.saddr = t.session_addr
ORDER BY 
    t.blocks DESC;
