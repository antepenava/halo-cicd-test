-- liquibase formatted sql
-- changeset HALODB:1764329236674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_delete_log_session_id.sql:null:5d572a455e825681657732acaa41788b7ee809a1:create

create index halodb.idx_mpd_sp_delete_log_session_id on
    halodb.mpd_sp_delete_log (
        session_id
    );

