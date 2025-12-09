-- liquibase formatted sql
-- changeset HALODB:1764329244650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_delete_log_session_id.sql:null:3a24b2775243e46fcea5dcc5e67d7eec55437e28:create

create index halodb.idx_mpd_substance_group_delete_log_session_id on
    halodb.mpd_substance_group_delete_log (
        session_id
    );

