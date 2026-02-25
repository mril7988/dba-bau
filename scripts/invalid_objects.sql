-- Invalid Database Objects
-- Lists all invalid objects that need recompilation

SELECT 
    owner,
    object_type,
    object_name,
    status,
    last_ddl_time,
    created
FROM 
    dba_objects
WHERE 
    status = 'INVALID'
    AND owner NOT IN ('SYS', 'SYSTEM', 'XDB', 'OUTLN', 'ORDSYS', 'MDSYS')
ORDER BY 
    owner,
    object_type,
    object_name;
