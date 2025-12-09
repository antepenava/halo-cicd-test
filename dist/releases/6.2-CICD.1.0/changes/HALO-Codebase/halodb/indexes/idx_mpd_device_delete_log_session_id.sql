-- liquibase formatted sql
-- changeset HALODB:1764329218951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_delete_log_session_id.sql:null:ee3cdf167c65378b6232b7ca63f5b48088ec59ab:create

create index halodb.idx_mpd_device_delete_log_session_id on
    halodb.mpd_device_delete_log (
        session_id
    );

