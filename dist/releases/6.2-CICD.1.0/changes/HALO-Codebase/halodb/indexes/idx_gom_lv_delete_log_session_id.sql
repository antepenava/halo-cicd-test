-- liquibase formatted sql
-- changeset HALODB:1764329130755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_delete_log_session_id.sql:null:39ee57ad1fca1c791e2d8c6428e831d0ecd95ad3:create

create index halodb.idx_gom_lv_delete_log_session_id on
    halodb.gom_lv_delete_log (
        session_id
    );

