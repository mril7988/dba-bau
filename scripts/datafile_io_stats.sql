-- Datafile I/O Statistics
-- Shows I/O performance metrics for all datafiles

SELECT 
    df.tablespace_name,
    df.file_name,
    fs.phyrds AS physical_reads,
    fs.phywrts AS physical_writes,
    ROUND(fs.readtim / NULLIF(fs.phyrds, 0), 2) AS avg_read_time_ms,
    ROUND(fs.writetim / NULLIF(fs.phywrts, 0), 2) AS avg_write_time_ms,
    ROUND((fs.phyrds + fs.phywrts) / NULLIF((SYSDATE - fs.creation_time) * 86400, 0), 2) AS iops,
    ROUND(df.bytes / 1024 / 1024 / 1024, 2) AS file_size_gb
FROM 
    dba_data_files df,
    v$filestat fs
WHERE 
    df.file_id = fs.file#
ORDER BY 
    (fs.phyrds + fs.phywrts) DESC;
