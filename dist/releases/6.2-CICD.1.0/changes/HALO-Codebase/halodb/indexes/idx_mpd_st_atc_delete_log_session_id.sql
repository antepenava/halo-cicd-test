-- liquibase formatted sql
-- changeset HALODB:1764329241020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_delete_log_session_id.sql:null:a2b392af53ac8b646889dd9253772045b6aa43fa:create

create index halodb.idx_mpd_st_atc_delete_log_session_id on
    halodb.mpd_st_atc_delete_log (
        session_id
    );

