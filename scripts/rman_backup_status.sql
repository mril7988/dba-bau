-- RMAN Backup Status Check
-- Shows recent RMAN backup status and completion details

SELECT 
    session_key,
    input_type,
    status,
    TO_CHAR(start_time, 'YYYY-MM-DD HH24:MI:SS') AS start_time,
    TO_CHAR(end_time, 'YYYY-MM-DD HH24:MI:SS') AS end_time,
    ROUND(elapsed_seconds / 60, 2) AS elapsed_minutes,
    ROUND(input_bytes / 1024 / 1024 / 1024, 2) AS input_gb,
    ROUND(output_bytes / 1024 / 1024 / 1024, 2) AS output_gb,
    output_device_type,
    compression_ratio
FROM 
    v$rman_backup_job_details
WHERE 
    start_time >= SYSDATE - 7  -- Last 7 days
ORDER BY 
    start_time DESC;
