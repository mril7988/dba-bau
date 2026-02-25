-- Index Status and Health Check
-- Shows index status, health, and potential issues

SELECT 
    i.owner,
    i.index_name,
    i.table_name,
    i.index_type,
    i.uniqueness,
    i.status,
    i.tablespace_name,
    ROUND(s.bytes / 1024 / 1024, 2) AS size_mb,
    i.num_rows,
    i.distinct_keys,
    i.clustering_factor,
    i.last_analyzed,
    CASE 
        WHEN i.status != 'VALID' THEN 'REBUILD REQUIRED'
        WHEN i.last_analyzed < SYSDATE - 30 THEN 'NEEDS ANALYSIS'
        ELSE 'OK'
    END AS health_status
FROM 
    dba_indexes i
    LEFT JOIN dba_segments s ON i.owner = s.owner AND i.index_name = s.segment_name
WHERE 
    i.owner NOT IN ('SYS', 'SYSTEM', 'XDB', 'OUTLN', 'ORDSYS', 'MDSYS')
ORDER BY 
    s.bytes DESC NULLS LAST,
    i.owner,
    i.index_name;
