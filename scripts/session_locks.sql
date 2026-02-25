-- Session Locks Information
-- Shows all current locks held by sessions

SELECT 
    s.sid,
    s.serial#,
    s.username,
    s.osuser,
    s.machine,
    s.program,
    l.type AS lock_type,
    DECODE(l.type,
        'MR', 'Media Recovery',
        'RT', 'Redo Thread',
        'UN', 'User Name',
        'TX', 'Transaction',
        'TM', 'DML',
        'UL', 'PL/SQL User Lock',
        'DX', 'Distributed Xaction',
        'CF', 'Control File',
        'IS', 'Instance State',
        'FS', 'File Set',
        'IR', 'Instance Recovery',
        'ST', 'Disk Space Transaction',
        'TS', 'Temp Segment',
        'IV', 'Library Cache Invalidation',
        'LS', 'Log Start or Switch',
        'RW', 'Row Wait',
        'SQ', 'Sequence Number',
        'TE', 'Extend Table',
        'TT', 'Temp Table',
        l.type) AS lock_description,
    DECODE(l.lmode,
        0, 'None',
        1, 'Null',
        2, 'Row Share',
        3, 'Row Exclusive',
        4, 'Share',
        5, 'Share Row Exclusive',
        6, 'Exclusive',
        TO_CHAR(l.lmode)) AS lock_mode,
    o.owner,
    o.object_name,
    o.object_type
FROM 
    v$session s,
    v$lock l,
    dba_objects o
WHERE 
    s.sid = l.sid
    AND l.id1 = o.object_id(+)
    AND s.username IS NOT NULL
ORDER BY 
    s.sid,
    l.type;
