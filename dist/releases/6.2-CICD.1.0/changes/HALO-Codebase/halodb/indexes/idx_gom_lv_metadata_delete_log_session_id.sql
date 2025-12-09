-- liquibase formatted sql
-- changeset HALODB:1764329131447 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_delete_log_session_id.sql:null:3c7cb2a60dfa765e62c3ba2d2ffa978a8362f1e4:create

create index halodb.idx_gom_lv_metadata_delete_log_session_id on
    halodb.gom_lv_metadata_delete_log (
        session_id
    );

