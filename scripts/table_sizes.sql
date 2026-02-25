-- Largest Tables by Size
-- Shows tables consuming the most space

SELECT 
    owner,
    table_name,
    tablespace_name,
    ROUND(bytes / 1024 / 1024 / 1024, 2) AS size_gb,
    ROUND(bytes / 1024 / 1024, 2) AS size_mb,
    num_rows,
    blocks,
    avg_row_len,
    last_analyzed
FROM 
    (
        SELECT 
            s.owner,
            s.segment_name AS table_name,
            s.tablespace_name,
            s.bytes,
            t.num_rows,
            s.blocks,
            t.avg_row_len,
            t.last_analyzed
        FROM 
            dba_segments s,
            dba_tables t
        WHERE 
            s.segment_type = 'TABLE'
            AND s.owner = t.owner
            AND s.segment_name = t.table_name
            AND s.owner NOT IN ('SYS', 'SYSTEM', 'XDB', 'OUTLN', 'ORDSYS', 'MDSYS')
    )
ORDER BY 
    bytes DESC
FETCH FIRST 50 ROWS ONLY;
