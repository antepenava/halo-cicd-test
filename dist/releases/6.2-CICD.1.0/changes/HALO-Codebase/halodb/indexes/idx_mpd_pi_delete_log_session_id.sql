-- liquibase formatted sql
-- changeset HALODB:1764329231103 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_delete_log_session_id.sql:null:f57ce2740a16da97de11b9f06196775a997969e6:create

create index halodb.idx_mpd_pi_delete_log_session_id on
    halodb.mpd_pi_delete_log (
        session_id
    );

