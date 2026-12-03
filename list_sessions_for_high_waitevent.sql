SELECT
    s.sid,
    s.serial#,
    s.username,
    s.status,
    s.machine,
    s.program,
    s.module,
    s.action,
    s.sql_id,
    s.prev_sql_id,
    s.event,
    s.wait_class,
    s.seconds_in_wait,
    s.logon_time
FROM v$session s
WHERE s.event = 'SQL*Net break/reset to client'
ORDER BY s.seconds_in_wait DESC;
