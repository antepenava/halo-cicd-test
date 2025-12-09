-- liquibase formatted sql
-- changeset HALODB:1764329244934 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_delete_log_session_id.sql:null:a5302e49f77f0de56b9148f9e5d808eae3f3c145:create

create index halodb.idx_mpd_substance_group_substance_delete_log_session_id on
    halodb.mpd_substance_group_substance_delete_log (
        session_id
    );

