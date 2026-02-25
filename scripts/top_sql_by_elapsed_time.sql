-- Top SQL Statements by Elapsed Time
-- Identifies SQL statements with highest elapsed time

SELECT 
    sql_id,
    child_number,
    executions,
    ROUND(elapsed_time / 1000000, 2) AS elapsed_seconds,
    ROUND(cpu_time / 1000000, 2) AS cpu_seconds,
    ROUND(elapsed_time / executions / 1000, 2) AS avg_elapsed_ms_per_exec,
    buffer_gets,
    disk_reads,
    rows_processed,
    parsing_schema_name,
    module,
    SUBSTR(sql_text, 1, 100) AS sql_text_preview
FROM 
    v$sql
WHERE 
    executions > 0
    AND elapsed_time > 0
ORDER BY 
    elapsed_time DESC
FETCH FIRST 20 ROWS ONLY;
