-- Top SQL Statements by Execution Count
-- Identifies most frequently executed SQL statements

SELECT 
    sql_id,
    child_number,
    executions,
    ROUND(elapsed_time / 1000000, 2) AS total_elapsed_seconds,
    ROUND(cpu_time / 1000000, 2) AS total_cpu_seconds,
    ROUND(elapsed_time / executions / 1000, 2) AS avg_elapsed_ms,
    buffer_gets,
    ROUND(buffer_gets / executions, 2) AS avg_buffer_gets,
    disk_reads,
    rows_processed,
    parsing_schema_name,
    SUBSTR(sql_text, 1, 100) AS sql_text_preview
FROM 
    v$sql
WHERE 
    executions > 0
ORDER BY 
    executions DESC
FETCH FIRST 20 ROWS ONLY;
