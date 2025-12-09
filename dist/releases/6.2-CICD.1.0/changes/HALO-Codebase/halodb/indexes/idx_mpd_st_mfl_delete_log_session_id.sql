-- liquibase formatted sql
-- changeset HALODB:1764329241550 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_delete_log_session_id.sql:null:4ffe80461204585cc36b7eaf923ad53b922c56a1:create

create index halodb.idx_mpd_st_mfl_delete_log_session_id on
    halodb.mpd_st_mfl_delete_log (
        session_id
    );

