-- Tablespace Usage Monitoring
-- Shows used and free space for all tablespaces

SELECT 
    df.tablespace_name,
    ROUND(df.total_space_mb, 2) AS total_mb,
    ROUND(df.total_space_mb - NVL(fs.free_space_mb, 0), 2) AS used_mb,
    ROUND(NVL(fs.free_space_mb, 0), 2) AS free_mb,
    ROUND(((df.total_space_mb - NVL(fs.free_space_mb, 0)) / df.total_space_mb) * 100, 2) AS pct_used
FROM 
    (
        SELECT 
            tablespace_name,
            SUM(bytes) / 1024 / 1024 AS total_space_mb
        FROM 
            dba_data_files
        GROUP BY 
            tablespace_name
    ) df
    LEFT JOIN (
        SELECT 
            tablespace_name,
            SUM(bytes) / 1024 / 1024 AS free_space_mb
        FROM 
            dba_free_space
        GROUP BY 
            tablespace_name
    ) fs ON df.tablespace_name = fs.tablespace_name
ORDER BY 
    pct_used DESC;
