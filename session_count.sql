-- Session Count --

SELECT 
    s.sql_id,
    COUNT(*) AS session_count,
    SUBSTR(q.sql_text,1,1000) AS sql_text
FROM v$session s
JOIN v$sql q ON s.sql_id = q.sql_id
WHERE s.status = 'ACTIVE'
GROUP BY s.sql_id, q.sql_text
ORDER BY session_count DESC;
