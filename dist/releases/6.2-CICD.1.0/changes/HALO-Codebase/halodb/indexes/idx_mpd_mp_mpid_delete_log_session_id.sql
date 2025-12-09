-- liquibase formatted sql
-- changeset HALODB:1764329224875 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_delete_log_session_id.sql:null:da67df563e142f3a37b0b24aa43e5d57f955ac3b:create

create index halodb.idx_mpd_mp_mpid_delete_log_session_id on
    halodb.mpd_mp_mpid_delete_log (
        session_id
    );

