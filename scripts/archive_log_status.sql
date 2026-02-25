-- Archive Log Status and Generation
-- Monitors archive log generation and disk usage

SELECT 
    TO_CHAR(first_time, 'YYYY-MM-DD') AS log_date,
    TO_CHAR(first_time, 'HH24') AS log_hour,
    COUNT(*) AS log_count,
    ROUND(SUM(blocks * block_size) / 1024 / 1024 / 1024, 2) AS total_gb,
    ROUND(AVG(blocks * block_size) / 1024 / 1024, 2) AS avg_mb,
    MIN(sequence#) AS min_sequence,
    MAX(sequence#) AS max_sequence
FROM 
    v$archived_log
WHERE 
    first_time >= SYSDATE - 7  -- Last 7 days
    AND dest_id = 1
GROUP BY 
    TO_CHAR(first_time, 'YYYY-MM-DD'),
    TO_CHAR(first_time, 'HH24')
ORDER BY 
    log_date DESC,
    log_hour DESC;
