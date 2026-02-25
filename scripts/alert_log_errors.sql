-- Alert Log Errors Check
-- Retrieves recent errors from the alert log

SELECT 
    originating_timestamp,
    message_text,
    message_level,
    message_id,
    module_id
FROM 
    v$diag_alert_ext
WHERE 
    originating_timestamp >= SYSDATE - 1  -- Last 24 hours
    AND message_level <= 1  -- Error level (1 = critical, 2 = severe, etc.)
ORDER BY 
    originating_timestamp DESC;
