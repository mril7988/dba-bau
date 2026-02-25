-- Undo Tablespace Usage and Monitoring
-- Shows undo space usage and retention information

SELECT 
    tablespace_name,
    ROUND(SUM(bytes) / 1024 / 1024 / 1024, 2) AS total_gb,
    ROUND((SUM(bytes) - SUM(maxbytes)) / 1024 / 1024 / 1024, 2) AS used_gb,
    ROUND(SUM(maxbytes) / 1024 / 1024 / 1024, 2) AS free_gb,
    ROUND(((SUM(bytes) - SUM(maxbytes)) / SUM(bytes)) * 100, 2) AS pct_used
FROM 
    dba_undo_extents
WHERE 
    status IN ('ACTIVE', 'UNEXPIRED')
GROUP BY 
    tablespace_name
UNION ALL
SELECT 
    'UNDO RETENTION' AS tablespace_name,
    NULL AS total_gb,
    NULL AS used_gb,
    ROUND(MAX(tuned_undoretention) / 60, 2) AS free_gb,
    NULL AS pct_used
FROM 
    v$undostat;
