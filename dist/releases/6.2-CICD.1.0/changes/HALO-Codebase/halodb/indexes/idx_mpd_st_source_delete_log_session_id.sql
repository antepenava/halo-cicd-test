-- liquibase formatted sql
-- changeset HALODB:1764329242834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_delete_log_session_id.sql:null:833080bf998f7d2a568d28a2195afe63f4bc77c3:create

create index halodb.idx_mpd_st_source_delete_log_session_id on
    halodb.mpd_st_source_delete_log (
        session_id
    );

