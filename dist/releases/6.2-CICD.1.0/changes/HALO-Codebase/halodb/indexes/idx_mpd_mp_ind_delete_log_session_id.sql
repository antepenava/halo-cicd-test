-- liquibase formatted sql
-- changeset HALODB:1764329223599 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_delete_log_session_id.sql:null:382bf5a0a532675d735964442f6f4caa54c915e1:create

create index halodb.idx_mpd_mp_ind_delete_log_session_id on
    halodb.mpd_mp_ind_delete_log (
        session_id
    );

