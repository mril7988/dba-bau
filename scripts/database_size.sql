-- Database Size Information
-- Shows total database size including datafiles, temp files, and redo logs

SELECT 
    'Total Database Size' AS component,
    ROUND(SUM(bytes)/1024/1024/1024, 2) AS size_gb
FROM 
    (
        SELECT bytes FROM v$datafile
        UNION ALL
        SELECT bytes FROM v$tempfile
        UNION ALL
        SELECT bytes FROM v$log
    )
UNION ALL
SELECT 
    'Datafiles' AS component,
    ROUND(SUM(bytes)/1024/1024/1024, 2) AS size_gb
FROM 
    v$datafile
UNION ALL
SELECT 
    'Temp Files' AS component,
    ROUND(SUM(bytes)/1024/1024/1024, 2) AS size_gb
FROM 
    v$tempfile
UNION ALL
SELECT 
    'Redo Logs' AS component,
    ROUND(SUM(bytes)/1024/1024/1024, 2) AS size_gb
FROM 
    v$log
ORDER BY 
    size_gb DESC;
