-- liquibase formatted sql
-- changeset HALODB:1764329222536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_delete_log_session_id.sql:null:d8beeb86ca3653f3c2928b8fa7f2e526c3f705f5:create

create index halodb.idx_mpd_mp_delete_log_session_id on
    halodb.mpd_mp_delete_log (
        session_id
    );

