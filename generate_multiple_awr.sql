BEGIN
    FOR r IN (
        SELECT snap_id AS begin_snap,
               LEAD(snap_id) OVER (ORDER BY snap_id) AS end_snap
        FROM dba_hist_snapshot
        WHERE snap_id >= 9464
          AND snap_id <= 9470
    ) LOOP
        IF r.end_snap IS NOT NULL THEN
            -- Call AWR report directly
            rdsadmin.rdsadmin_diagnostic_util.awr_report(
                r.begin_snap,
                r.end_snap,
                'HTML',
                'BDUMP'
            );
        END IF;
    END LOOP;
END;
/
