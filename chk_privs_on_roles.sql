SELECT 'SYSTEM PRIV' as priv_type, privilege as name FROM dba_sys_privs WHERE grantee = 'YOUR_ROLE_NAME'
UNION ALL
SELECT 'OBJECT PRIV', owner || '.' || table_name || ' (' || privilege || ')' FROM dba_tab_privs WHERE grantee = 'YOUR_ROLE_NAME'
UNION ALL
SELECT 'NESTED ROLE', granted_role FROM dba_role_privs WHERE grantee = 'YOUR_ROLE_NAME';
