-- liquibase formatted sql
-- changeset HALODB:1764329245637 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_delete_log_session_id.sql:null:029890a01bbf0aac28bc2834591e7e390b9f62ad:create

create index halodb.idx_mpd_substance_name_delete_log_session_id on
    halodb.mpd_substance_name_delete_log (
        session_id
    );

